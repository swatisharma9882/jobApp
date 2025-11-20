import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/core/utils/app_constant.dart';
import 'package:nas_iii/core/utils/common_file_picker.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/data/model/request_model/profile_request.dart';
import 'package:nas_iii/data/model/response_model/profile_response_model.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';
import 'package:nas_iii/data/model/response_model/user_location.dart';
import 'package:nas_iii/domain/repositories/hirer_profile_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/dialogs/date_picker_dialog.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';
import 'package:nas_iii/presentation/widgets/extension_files.dart';

class HirerProfileController extends GetxController {
  final HirerProfileRepository profileRepo = Get.find<HirerProfileRepository>();
  final profileFormKey = GlobalKey<FormState>();

  RxBool isEditing = false.obs;
  final isLoading = false.obs;

  Rx<String> email = "".obs;
  Rx<String> phone = "".obs;
  Rx<DateTime> dateOfBirth = Rx(DateTime.now());
  Rx<String> uploadedId = "".obs;
  Rx<String> skills = "".obs;
  Rx<String> contactInfo = "".obs;
  Rx<String> description = "".obs;
  Rx<String> name = "".obs;
  Rx<double> lat = 0.0.obs;
  Rx<double> lng = 0.0.obs;
  Rx<String> filePath = ''.obs;
  Rxn<File> fileValue = Rxn();
  Rx<String> idPath = ''.obs;

  Rxn<String> avatarPath = Rxn();

  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController ageController;
  late TextEditingController uploadedIdController;
  late TextEditingController skillsController;
  late TextEditingController contactInfoController;
  late TextEditingController descriptionController;

  Rxn<ProfileResponseModel> profileResponse = Rxn();

  @override
  void onInit() {
    super.onInit();
    emailController = TextEditingController(text: email.value);
    phoneController = TextEditingController(text: phone.value);
    ageController = TextEditingController(text: dateOfBirth.value.formatDateOfBirth());
    uploadedIdController = TextEditingController(text: uploadedId.value.shortenFileName());
    skillsController = TextEditingController(text: skills.value);
    contactInfoController = TextEditingController(text: contactInfo.value);
    descriptionController = TextEditingController(text: description.value);
    fetchUserProfile();
  }

  @override
  void onClose() {
    emailController.dispose();
    phoneController.dispose();
    ageController.dispose();
    uploadedIdController.dispose();
    skillsController.dispose();
    contactInfoController.dispose();
    descriptionController.dispose();
    super.onClose();
  }

  void toggleEdit() {
    isEditing.value = !isEditing.value;
  }

  /// Save data from controllers back into Rx values
  void saveLocalProfile() {
    email.value = emailController.text;
    phone.value = phoneController.text;
    // dateOfBirth.value = ageController.text;
    uploadedId.value = uploadedIdController.text;
    skills.value = skillsController.text;
    contactInfo.value = contactInfoController.text;
    description.value = descriptionController.text;
    isEditing.value = false;
  }

  Future<void> fetchUserProfile() async {
    if (isLoading.value) return;

    isLoading.value = true;

    Get.closeAllSnackbars();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showLoaderDialog(Get.context!);
    });

    try {
      final ApiResult<ProfileResponseModel> result = await profileRepo.getProfile();

      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      if (result is ApiSuccess<ProfileResponseModel>) {
        profileResponse.value = result.data;

        /// Update Rx values from response
        email.value = profileResponse.value?.data.email ?? '';
        name.value = profileResponse.value?.data.name ?? '';
        phone.value = profileResponse.value?.data.mobile ?? '';
        dateOfBirth.value = profileResponse.value?.data.dateOfBirth ?? DateTime.now();
        uploadedId.value = profileResponse.value?.data.idPhoto ?? '';
        contactInfo.value = profileResponse.value?.data.address ?? '';
        description.value = profileResponse.value?.data.bio ?? '';
        lat.value = profileResponse.value?.data.location.coordinates[0] ?? 0.0;
        lng.value = profileResponse.value?.data.location.coordinates[1] ?? 0.0;
        avatarPath.value = profileResponse.value?.data.profilePhoto ?? AppConstant.profileImage;

        /// Update TextEditingControllers from response
        emailController.text = email.value;
        phoneController.text = phone.value;
        ageController.text = dateOfBirth.value.formatDateOfBirth();
        uploadedIdController.text = uploadedId.value.shortenFileName();
        skillsController.text = skills.value;
        contactInfoController.text = contactInfo.value;
        descriptionController.text = description.value;

        saveDataInStorage(profileResponse);

      } else if (result is ApiFailure<ProfileResponseModel>) {

        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackbarUtil.showError('${S.current.error}: $e');
    } finally {
      if (Get.isDialogOpen ?? false) {
        await Future.delayed(Duration(milliseconds: 1500));
        Get.back();
      }
      isLoading.value = false;
    }
  }

  Future<void> updateUserProfile() async {
    if (isLoading.value) return;

    if (profileFormKey.currentState!.validate()) {
      saveLocalProfile();
      isLoading.value = true;
      showLoaderDialog(Get.context!);

      try {
        final request = UpdateProfileRequest(
          name: name.value,
          mobile: phoneController.text,
          bio: descriptionController.text,
          lng: lng.value,
          lat: lat.value,
          address: contactInfo.value,
          uploadPhotoPath: filePath.value,
          dateOfBirth: dateOfBirth.value,
          uploadIdPath: idPath.value,
        );

        final ApiResult<SuccessResponseModel> result = await profileRepo.updateProfile(request);

        if (Get.isDialogOpen ?? false) Get.back();

        if (result is ApiSuccess<SuccessResponseModel>) {
          isLoading.value = false;
          await fetchUserProfile();
          SnackbarUtil.showSuccess(result.data.message ?? '');
          isEditing.value = false;
        } else if (result is ApiFailure<SuccessResponseModel>) {
          SnackbarUtil.showError(result.error.message);
        }
      } catch (e) {
        if (Get.isDialogOpen ?? false) Get.back();
        SnackbarUtil.showError(S.current.somethingWentWrong(e));
      } finally {
        isLoading.value = false;
      }
    }
  }

  Future<void> onChangeAvatar(BuildContext context) async {
    final PickedFileResult? result = await FilePickerUtil.pickImageFromCameraOrGallery(
      context,
      name: S.of(context).pickIdImage,
    );

    if (result != null) {
      filePath.value = result.path;
      fileValue.value = result.file;
    }
  }

  Future<void> onChangeId(BuildContext context) async {
    final PickedFileResult? result = await FilePickerUtil.pickImageFromCameraOrGallery(
      context,
      name: S.of(context).pickIdImage,
    );

    if (result != null) {
      idPath.value = result.path;
    }
  }

  void pickDateOfBirth(BuildContext context) async {
    DateTime? picked = await CalendarDialog.show(
      context: context,
      initialDate: dateOfBirth.value,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      title: S.current.pickYourBirthDate,
    );

    if (picked != null) {
      dateOfBirth.value = picked;
      ageController.text = dateOfBirth.value.formatDateOfBirth();
    }
  }


  Future<void> getDataFromStorage() async {
    UserLocation? data = await AppStorage().getLocation();
    if (data != null) {
      lat.value = data.latitude;
      lng.value = data.longitude;
      contactInfo.value = data.address;
    }
  }

  Future<void> saveDataInStorage(Rxn<ProfileResponseModel> profileResponse) async {
    await AppStorage().saveProfile(profileResponse.value?.data.profilePhoto ?? '');
  }
}

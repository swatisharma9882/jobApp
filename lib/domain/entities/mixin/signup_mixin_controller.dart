import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/login_screen/controllers/login_screen_controller.dart';
import 'package:nas_iii/app/modules/hirer/login_screen/views/screen/verification_screen.dart';
import 'package:nas_iii/app/modules/hirer/map_screen/controller/location_controller.dart';
import 'package:nas_iii/core/api/api_constants.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/core/utils/common_file_picker.dart';
import 'package:nas_iii/core/utils/notification_service.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/data/model/request_model/signup_request.dart';
import 'package:nas_iii/data/model/response_model/signup_response.dart';
import 'package:nas_iii/domain/repositories/login_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_country_picker.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';
import 'package:nas_iii/presentation/widgets/extension_files.dart';
import 'package:path/path.dart' as p;
import 'package:url_launcher/url_launcher.dart';

mixin SignupMixinController {
  final loginRepo = Get.find<LoginRepository>();
  final signUpFormKey = GlobalKey<FormState>();
  final phoneFieldKey = GlobalKey<PhoneFieldWithCountryPickerState>();
  final locationController = Get.find<LocationController>();

  LoginScreenController get loginController;

  final firstNameFocus = FocusNode();
  final lastNameFocus = FocusNode();
  final emailFocus = FocusNode();
  final phoneFocus = FocusNode();
  final bioFocus = FocusNode();

  // Form fields
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final bioController = TextEditingController();

  // ID and photo files (paths or names)
  final RxString uploadedIdFile = ''.obs;
  final RxString uploadedPhotoFile = ''.obs;
  final RxString uploadedIdFileName = ''.obs;
  final RxString uploadedPhotoFileName = ''.obs;
  final pickedPhotoFile = Rx<File?>(null);
  final uploadedIdController = TextEditingController();
  final uploadedPhotoController = TextEditingController();

  // Terms & Conditions checkbox
  final RxBool isTermAndConditionCheck = false.obs;
  final RxBool isTermAndConditionCheckShowError = false.obs;

  // Loading state
  final RxBool isLoading = false.obs;
  final Rxn<SignupResponse> signUpResponse = Rxn();

  // Toggle checkbox
  void toggleTermsAndCondition() {
    isTermAndConditionCheck.value = !isTermAndConditionCheck.value;
    if (isTermAndConditionCheck.value) {
      isTermAndConditionCheckShowError.value = false;
    }
  }

  Future<void> openPrivacyPolicy() async {
    final url = Uri.parse(ApiConstants.privacyUrl);

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  Future<void> pickIdFile(BuildContext context) async {
    final PickedFileResult? result = await FilePickerUtil.pickImageFromCameraOrGallery(
      context,
      name: S.of(context).pickIdImage,
    );

    if (result != null) {
      uploadedIdFileName.value = p.basename(result.path.shortenFileName());
      uploadedIdController.text = p.basename(result.path.shortenFileName());

      uploadedIdFile.value = result.path;
    }
  }

  Future<void> pickPhotoFile(BuildContext context) async {
    final PickedFileResult? result = await FilePickerUtil.pickImageFromCamera(verify: true);

    if (result != null) {
      uploadedPhotoFile.value = result.path;
      uploadedPhotoFileName.value = p.basename(result.fileName.shortenFileName());
      uploadedPhotoController.text = p.basename(result.fileName.shortenFileName());
      pickedPhotoFile.value = result.file;
    } else {
      uploadedPhotoFile.value = '';
      uploadedPhotoFileName.value = '';
      pickedPhotoFile.value = null;
    }
  }

  Future<void> submitSignup() async {
    if (isLoading.value) return;

    if (!isTermAndConditionCheck.value) {
      isTermAndConditionCheckShowError.value = true;
      // SnackbarUtil.showWarning(S.current.pleaseAcceptTermsAndConditions);
      return;
    }

    if (signUpFormKey.currentState?.validate() ?? false) {
      isLoading.value = true;
      Get.closeAllSnackbars();
      showLoaderDialog(Get.context!);
      try {
        SignupRequest request = SignupRequest(
          name: firstNameController.text + lastNameController.text,
          email: emailController.text,
          mobile: phoneFieldKey.currentState?.fullPhoneNumber ?? '',
          bio: bioController.text,
          lat: locationController.latitude.value,
          lng: locationController.longitude.value,
          address: locationController.address.value,
          uploadIdPath: uploadedIdFile.value,
          uploadPhotoPath: uploadedPhotoFile.value,
          fcmToken: await NotificationService().getToken() ?? '',
        );

        var result = await loginRepo.signup(request);

        if (Get.isDialogOpen ?? false) {
          Get.back();
        }

        if (result is ApiSuccess<SignupResponse>) {
          signUpResponse.value = result.data;
          AppStorage().saveUserEmail(signUpResponse.value?.data?.email ?? '');
          SnackbarUtil.showSuccess(result.data.message ?? '');
          await Future.delayed(Duration(milliseconds: 500));
          loginController.verificationClearText();
          loginController.startVerificationTimer();
          Get.to(() => VerificationScreen(signUpResponse.value?.data?.email));
        } else if (result is ApiFailure<SignupResponse>) {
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
  }

  void signupClearFields() {
    firstNameController.clear();
    lastNameController.clear();
    mobileController.clear();
    emailController.clear();
    bioController.clear();
    uploadedIdFile.value = '';
    uploadedPhotoFile.value = '';
    uploadedIdFileName.value = '';
    uploadedPhotoFileName.value = '';
    uploadedIdController.clear();
    uploadedPhotoController.clear();

  }
}

import 'dart:io';

import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/map_screen/controller/location_controller.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/data/model/request_model/user_information_request.dart';
import 'package:nas_iii/data/model/response_model/user_information_response.dart';
import 'package:nas_iii/domain/repositories/login_repository.dart';
import 'package:flutter/material.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/core/utils/app_logger.dart';
import 'package:nas_iii/core/utils/common_file_picker.dart';
import 'package:nas_iii/data/model/response_model/signup_response.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_country_picker.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';
import 'package:nas_iii/presentation/widgets/extension_files.dart';
import 'package:path/path.dart' as p;

class OnboardingProfileController extends GetxController {
  final loginRepo = Get.find<LoginRepository>();
  final locationController = Get.find<LocationController>();
  final RxBool isLoading = false.obs;
  final userInfoFormKey = GlobalKey<FormState>();
  final authPhoneFieldKey = GlobalKey<PhoneFieldWithCountryPickerState>();
  final authMobileController = TextEditingController();
  final authBioController = TextEditingController();

  final SignupResponse? response = Get.arguments as SignupResponse;
  final RxString authUploadedIdFile = ''.obs;
  final RxString authUploadedPhotoFile = ''.obs;
  final RxString authUploadedIdFileName = ''.obs;
  final authPickedPhotoFile = Rx<File?>(null);

  final authMobileFocusNode = FocusNode();

  Future<void> authPickPhotoFile(BuildContext context) async {
    final PickedFileResult? result = await FilePickerUtil.pickImageFromCameraOrGallery(context);

    if (result != null) {
      authUploadedPhotoFile.value = result.path;
      authPickedPhotoFile.value = result.file;
    }
  }

  Future<void> authPickIdFile(BuildContext context) async {
    final PickedFileResult? result = await FilePickerUtil.pickImageFromCameraOrGallery(context);

    if (result != null) {
      authUploadedIdFileName.value = p.basename(result.path.shortenFileName(maxLength: 12));

      authUploadedIdFile.value = result.path;
    }
  }

  Future<void> socialSignup() async {
    if (isLoading.value) return;

    isLoading.value = true;

    try {
      if (userInfoFormKey.currentState?.validate() ?? false) {
        Get.closeAllSnackbars();
        showLoaderDialog(Get.context!);
        UserInformationRequest request = UserInformationRequest(
          name: response?.data?.name ?? '',
          mobile: authPhoneFieldKey.currentState?.fullPhoneNumber ?? '',
          bio: authBioController.text,
          lat: locationController.latitude.value,
          lng: locationController.longitude.value,
          address: locationController.address.value,
          idPhoto: authUploadedIdFile.value,
          profilePhoto: authUploadedPhotoFile.value,
        );
        AppLogger.instance.t(request.toJson());
        var result = await loginRepo.profileUpdate(request);
        if (Get.isDialogOpen ?? false) {
          Get.back();
        }
        if (result is ApiSuccess<UserInformationResponse>) {
          SnackbarUtil.showSuccess(result.data.message);
          if (result.data.data != null) {
            saveLogin(response, result.data.data!);
          }

          await Future.delayed(Duration(milliseconds: 500));
          Get.offAllNamed(Routes.HOME_SCREEN);
          await AppStorage().setLoggedIn(true);
        } else if (result is ApiFailure<UserInformationResponse>) {
          SnackbarUtil.showError(result.error.message);
        }
      } else {
        isLoading.value = false;
      }
    } catch (e) {
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }
      await Future.delayed(Duration.zero);
      SnackbarUtil.showError('${S.current.error}: $e');
    } finally {
      if (Get.isDialogOpen ?? false) {
        await Future.delayed(Duration(milliseconds: 1500));
        Get.back();
      }
      isLoading.value = false;
    }
  }

  Future<void> saveLogin(SignupResponse? signupResponse, UserInfoData userInfoData) async {
    try {
      await AppStorage().setLoggedIn(true);
      final userData = signupResponse?.data;
      await Future.wait([
        AppStorage().saveUserId(userInfoData.userId ?? ''),
        AppStorage().saveUserName(userData?.name ?? ''),
        AppStorage().saveUserEmail(userData?.email ?? ''),
        AppStorage().saveProfile(userData?.profilePhoto ?? ''),
      ]);

      AppLogger.instance.i('User info saved: ${userInfoData.userId}');
    } catch (e) {
      AppLogger.instance.e('Error saving user info: $e');
    }
  }
}

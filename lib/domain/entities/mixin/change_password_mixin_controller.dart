import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/data/model/request_model/verification_request.dart';
import 'package:nas_iii/data/model/response_model/verification_response.dart';
import 'package:nas_iii/domain/repositories/login_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

mixin ChangePasswordMixinController {
  /// Repository for login and password-related operations
  final LoginRepository loginRepo = Get.find<LoginRepository>();

  /// Observable for toggling visibility of password field
  final RxBool setObscure = true.obs;
  final RxBool confirmObscure = true.obs;

  /// Controllers for the password input fields
  final TextEditingController setPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  /// Loading state to prevent duplicate submissions
  final RxBool isLoading = false.obs;

  /// Toggle the visibility of the new password field
  void passwordToggleObscure() {
    setObscure.toggle();
  }

  /// Toggle the visibility of the confirm password field
  void confirmPasswordToggleObscure() {
    confirmObscure.toggle();
  }

  /// Validates both password fields
  bool validatePasswords() {
    final String password = setPasswordController.text.trim();
    final String confirmPassword = confirmPasswordController.text.trim();

    if (password.isEmpty) {
      SnackbarUtil.showError("Please enter a new password");
      return false;
    }

    if (password.length < 8) {
      SnackbarUtil.showError("Password must be at least 8 characters long");
      return false;
    }

    // Optional: Uncomment if you want stronger password policies
    // if (!RegExp(r'[A-Z]').hasMatch(password)) {
    //   SnackbarUtil.showError("Password must contain at least one uppercase letter");
    //   return false;
    // }
    //
    // if (!RegExp(r'[0-9]').hasMatch(password)) {
    //   SnackbarUtil.showError("Password must contain at least one number");
    //   return false;
    // }

    if (confirmPassword.isEmpty) {
      SnackbarUtil.showError("Please confirm your password");
      return false;
    }

    if (password != confirmPassword) {
      SnackbarUtil.showError("Passwords do not match");
      return false;
    }

    return true;
  }


  Future<void> setPasswordCall() async {
    if (isLoading.value) return;

    if (!validatePasswords()) return;

    isLoading.value = true;
    Get.closeAllSnackbars();
    showLoaderDialog(Get.context!);

    try {
      final request = VerificationRequest.setPassword(setPasswordController.text);
      final result = await loginRepo.setPassword(request);

      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      if (result is ApiSuccess<VerificationResponse>) {
        final response = result.data;
        SnackbarUtil.showSuccess(response.message ?? 'Password updated successfully');


        await _saveUserInfo(response);


        await Future.delayed(const Duration(milliseconds: 500));
        Get.offAllNamed(Routes.HOME_SCREEN);
      } else if (result is ApiFailure<VerificationResponse>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackbarUtil.showError('${S.current.error}: $e');
    } finally {

      if (Get.isDialogOpen ?? false) {
        await Future.delayed(const Duration(milliseconds: 1500));
        Get.back();
      }
      isLoading.value = false;
    }
  }
  Future<void> _saveUserInfo(VerificationResponse? response) async {
    if (response == null) return;

    await AppStorage().setLoggedIn(true);
    await AppStorage().saveProfile(response.data?.profilePhoto ?? '');
    await AppStorage().saveUserEmail(response.data?.email ?? '');
    await AppStorage().saveUserName(response.data?.name ?? '');
  }
}

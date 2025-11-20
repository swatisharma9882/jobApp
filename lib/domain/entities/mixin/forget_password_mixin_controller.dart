import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/login_screen/views/screen/verification_screen.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/data/model/request_model/verification_request.dart';
import 'package:nas_iii/data/model/response_model/forget_password.dart';
import 'package:nas_iii/domain/repositories/login_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

mixin ForgetPasswordMixinController {
  final loginRepo = Get.find<LoginRepository>();
  final forgetPasswordFormKey = GlobalKey<FormState>();

  final RxBool obscure = true.obs;
  final forgetEmailController = TextEditingController();
  final isLoading = false.obs;

  void toggleObscure() {
    obscure.value = !obscure.value;
  }

  Future<void> onForgetPassword() async {
    if (isLoading.value) return;
    isLoading.value = true;

    if (forgetPasswordFormKey.currentState?.validate() ?? false) {
      Get.closeAllSnackbars();
      showLoaderDialog(Get.context!);
      try {
        final forgetPasswordRequest = VerificationRequest.setEmail(forgetEmailController.text);
        var result = await loginRepo.forgetPassword(forgetPasswordRequest);

        if (Get.isDialogOpen ?? false) {
          Get.back();
        }

        if (result is ApiSuccess<ForgetPasswordResponse>) {
          SnackbarUtil.showSuccess(result.data.message ?? '');
          AppStorage().saveUserEmail(result.data.data?.email ?? '');
          await Future.delayed(Duration(milliseconds: 500));
          Get.to(() => VerificationScreen(result.data.data?.email, isForgetPassword: true));
        } else if (result is ApiFailure<ForgetPasswordResponse>) {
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
    } else {
      isLoading.value = false;
    }
  }
}

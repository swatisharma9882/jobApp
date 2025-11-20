import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/login_screen/views/screen/set_password_screen.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/verification_request.dart';
import 'package:nas_iii/data/model/response_model/otp_verification.dart';
import 'package:nas_iii/domain/repositories/login_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

mixin VerificationMixinController {
  final loginRepo = Get.find<LoginRepository>();
  final verificationKey = GlobalKey<FormState>();
  final RxBool obscure = false.obs;
  final Rx<String> email = "".obs;
  final verificationCode = TextEditingController();
  final isLoading = false.obs;
  final Rx<String> customerEmail = ''.obs;

  /// Timer fields
  var remainingSeconds = 120.obs;
  Timer? timer;

  void toggleObscure() {
    obscure.value = !obscure.value;
  }

  void updateData(String newValue) {
    email.value = newValue;
  }

  String maskEmail(String email) {
    email = email.trim().toLowerCase();

    if (!email.contains('@')) return email;

    final parts = email.split('@');
    if (parts.length != 2) return email;

    final name = parts[0];
    final domain = parts[1];

    if (name.isEmpty) return email;

    if (name.length <= 2) {
      return '***@$domain';
    }

    final lastTwo = name.substring(name.length - 2);
    final masked = '*' * (name.length - 2);

    return '$masked$lastTwo@$domain';
  }

  Future<void> verifyCode(String? email, bool? isForgetPassword) async {
    if (isLoading.value) return;

    if (verificationKey.currentState?.validate() == false) {
      return;
    }

    isLoading.value = true;

    Get.closeAllSnackbars();
    showLoaderDialog(Get.context!);

    try {
      final request = VerificationRequest.verify(email ?? '', verificationCode.text);

      final ApiResult<OtpVerifyResponse> result = isForgetPassword == true
          ? await loginRepo.verifyCodeForgetPassword(request)
          : await loginRepo.verifyCode(request);

      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      if (result is ApiSuccess<OtpVerifyResponse>) {
        SnackbarUtil.showSuccess(result.data.message ?? '');
        Get.to(() => SetPasswordScreen());
      } else if (result is ApiFailure<OtpVerifyResponse>) {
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

  void startTimer() {
    remainingSeconds.value = 120;
    timer?.cancel();

    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds.value > 0) {
        remainingSeconds.value--;
      } else {
        timer.cancel();
      }
    });
  }

  bool get isResendAvailable => remainingSeconds.value == 0;

  Future<void> onResendCode(String? email) async {
    if (!isResendAvailable) return;
    if (isLoading.value) return;

    isLoading.value = true;

    try {
      final request = VerificationRequest.setEmail(email ?? '');

      showLoaderDialog(Get.context!);

      var result = await loginRepo.resendOtp(request);

      Get.back();

      if (result is ApiSuccess<OtpVerifyResponse>) {
        SnackbarUtil.showSuccess(result.data.message ?? '');

        /// Restart timer on successful resend
        startTimer();
      } else if (result is ApiFailure<OtpVerifyResponse>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      Get.snackbar(S.current.error, e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  /// Dispose timer
  void disposeTimer() {
    timer?.cancel();
    timer = null;
  }
}

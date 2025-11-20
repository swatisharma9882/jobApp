import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/core/utils/notification_service.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/data/model/response_model/login_response.dart';
import 'package:nas_iii/domain/repositories/login_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

import '../../../data/model/request_model/login_request.dart';

mixin LoginMixinController {
  final RxBool obscure = false.obs;
  final loginRepo = Get.find<LoginRepository>();
  final loginFormKey = GlobalKey<FormState>();
  final loginEmailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;

  void toggleObscure() {
    obscure.value = !obscure.value;
  }

  Future<void> onLoginClick() async {
    if (isLoading.value) return;

    isLoading.value = true;

    if (loginFormKey.currentState!.validate()) {
      try {
        LoginRequest request = LoginRequest(
          email: loginEmailController.text,
          password: passwordController.text,
          fcmToken: await NotificationService().getToken()??''
        );
        Get.closeAllSnackbars();
        showLoaderDialog(Get.context!);
        final result = await loginRepo.login(request);

        if (Get.isDialogOpen ?? false) {
          Get.back();
        }

        if (result is ApiSuccess<LoginResponse>) {
          _saveStorage(result.data);
          SnackbarUtil.showSuccess(result.data.message);
          await Future.delayed(Duration(milliseconds: 500));
          Get.offNamed(Routes.HOME_SCREEN);
        } else if (result is ApiFailure<LoginResponse>) {
          SnackbarUtil.showError(result.error.message);
        }
      } catch (e) {
        SnackbarUtil.showError('${S.current.error} $e');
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

  Future<void> _saveStorage(LoginResponse? response) async {
    await AppStorage().setLoggedIn(true);
    await AppStorage().saveProfile(response?.data?.profilePhoto ?? '');
    await AppStorage().saveUserEmail(response?.data?.email ?? '');
    await AppStorage().saveUserName(response?.data?.name ?? '');
    await AppStorage().saveUserId(response?.data?.id ?? '');
  }

  void loginClearFields() {
    loginEmailController.clear();
    passwordController.clear();
  }
}

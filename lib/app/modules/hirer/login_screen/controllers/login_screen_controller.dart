import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/map_screen/controller/location_controller.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/app_status.dart';
import 'package:nas_iii/domain/entities/mixin/auth_mixin_controller.dart';
import 'package:nas_iii/domain/entities/mixin/change_password_mixin_controller.dart';
import 'package:nas_iii/domain/entities/mixin/forget_password_mixin_controller.dart';
import 'package:nas_iii/domain/entities/mixin/login_mixin_controller.dart';
import 'package:nas_iii/domain/entities/mixin/signup_mixin_controller.dart';
import 'package:nas_iii/domain/entities/mixin/verification_mixin_controller.dart';
import 'package:nas_iii/presentation/widgets/auth_header.dart';

class LoginScreenController extends GetxController
    with
        LoginMixinController,
        ChangePasswordMixinController,
        VerificationMixinController,
        ForgetPasswordMixinController,
        AuthControllerMixin,
        SignupMixinController {
  Rx<HeaderTab> selectedTab = Rx(HeaderTab.login);
  PageController pageController = PageController(initialPage: 0);
  final location = Get.find<LocationController>();
  final profileImage = "".obs;

  @override
  void onInit() {
    setStatusBarTheme();
    location.fetchLocation();
    super.onInit();
  }

  void onTabSelected(HeaderTab tab) {
    selectedTab.value = tab;

    final pageIndex = tab == HeaderTab.login ? 0 : 1;
    pageController.animateToPage(
      pageIndex,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void onPageChanged(int index) {
    selectedTab.value = index == 0 ? HeaderTab.login : HeaderTab.signup;
    if (index != 0) {
      loginClearFields();
    } else {
      signupClearFields();
    }
  }

  void verificationClearText() {
    verificationCode.clear();
  }

  void startVerificationTimer() {
    disposeTimer();
    startTimer();
  }

  @override
  void onClose() {
    pageController.dispose();
    forgetEmailController.dispose();
    verificationCode.dispose();
    loginEmailController.dispose();
    passwordController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    bioController.dispose();
    confirmPasswordController.dispose();
    setPasswordController.dispose();
    uploadedIdController.dispose();
    uploadedPhotoController.dispose();
    firstNameFocus.dispose();
    lastNameFocus.dispose();
    emailFocus.dispose();
    phoneFocus.dispose();
    bioFocus.dispose();
    timer?.cancel();
    super.onClose();
  }

  @override
  LoginScreenController get loginController => Get.find<LoginScreenController>();

  setStatusBarTheme() {
    AppStatusBar.setStatusBar(color: AppColors.headerColor, iconBrightness: Brightness.dark);
  }
}

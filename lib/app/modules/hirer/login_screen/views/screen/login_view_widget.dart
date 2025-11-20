import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/login_screen/controllers/login_screen_controller.dart';
import 'package:nas_iii/app/modules/hirer/login_screen/views/screen/forget_password_screen.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/custom_text_formater.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/core/utils/validations_file.dart';
import 'package:nas_iii/gen/assets.gen.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';
import 'package:nas_iii/presentation/widgets/common_form_text_field.dart';

class LoginViewWidget extends GetView<LoginScreenController> {
  const LoginViewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.getWidth(40),
          vertical: SizeConfig.getHeight(14),
        ),
        child: Form(
          key: controller.loginFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: SizeConfig.getHeight(32)),
              AppTextField(
                label: S.of(context).emailAddress,
                controller: controller.loginEmailController,
                hintText: S.of(context).enterYourEmail,
                validator: (value) => AppValidator.validateEmail(value),
              ),
              SizedBox(height: SizeConfig.getHeight(32)),

              AppTextField(
                label: S.of(context).password,
                hintText: S.of(context).enterYourPassword,
                controller: controller.passwordController,
                isPassword: true,
                inputFormatter: [CustomInputFormatter.noLeadingSpace(maxLength: 20)],
                obscureTextRx: controller.obscure,
                onToggleObscure: controller.toggleObscure,
                validator: (value) =>
                    AppValidator.validateNotEmpty(value, msg: S.of(context).passwordRequired),
              ),
              SizedBox(height: SizeConfig.getHeight(18)),
              GestureDetector(
                onTap: () {
                  Get.to(ForgetPasswordScreen());
                },
                child: Text(
                  S.of(context).forgotPassword,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.forgetPassword,
                    fontSize: SizeConfig.responsiveTextSize(16),
                  ),
                ),
              ),
              SizedBox(height: SizeConfig.getHeight(32)),
              CustomButton(
                text: S.of(context).login,
                onPressed: () {
                  controller.onLoginClick();
                },
              ),

              SizedBox(height: SizeConfig.getHeight(32)),
              Center(
                child: Text(
                  S.of(context).orUseOneOfYourSocialProfiles,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.textFieldColor,
                    fontSize: SizeConfig.responsiveTextSize(16),
                  ),
                ),
              ),
              SizedBox(height: SizeConfig.getHeight(32)),

              /// Google Sign-In Button
              Center(
                child: GestureDetector(
                  onTap: () {
                    controller.signInWithGoogle();
                  },
                  child: Container(
                    width: SizeConfig.getWidth(357),
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(width: 1),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Assets.images.google.image(
                          width: SizeConfig.getWidth(24),
                          height: SizeConfig.getHeight(24),
                          fit: BoxFit.contain,
                        ),
                        SizedBox(width: SizeConfig.getWidth(14)),
                        Text(
                          "${S.of(context).signInWithGoogle}     ",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: SizeConfig.responsiveTextSize(16),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: SizeConfig.getHeight(15)),

              /// Facebook Sign-In Button
              Center(
                child: GestureDetector(
                  onTap: () {
                    controller.signInWithFacebook();
                  },
                  child: Container(
                    width: SizeConfig.getWidth(357),
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(width: 1),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Assets.images.facebook.image(
                          width: SizeConfig.getWidth(26),
                          height: SizeConfig.getHeight(26),
                          fit: BoxFit.contain,
                        ),
                        SizedBox(width: SizeConfig.getWidth(12)),
                        Text(
                          S.of(context).signInWithFacebookTitle,
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: SizeConfig.responsiveTextSize(16),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: SizeConfig.getWidth(4)),
            ],
          ),
        ),
      ),
    );
  }
}

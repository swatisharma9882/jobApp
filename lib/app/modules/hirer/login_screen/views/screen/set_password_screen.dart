import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/login_screen/controllers/login_screen_controller.dart';
import 'package:nas_iii/core/utils/custom_text_formater.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/auth_header.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';
import 'package:nas_iii/presentation/widgets/common_form_text_field.dart';

class SetPasswordScreen extends GetView<LoginScreenController> {
  const SetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.white,
        systemNavigationBarDividerColor: Colors.white,
        systemNavigationBarContrastEnforced: false,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Container(
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LogoHeaderCard(showCenterText: true, centerText: S.of(context).setPassword),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: SizeConfig.getHeight(48)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(40)),
                        child: AppTextField(
                          label: S.of(context).newPassword,
                          controller: controller.setPasswordController,
                          hintText: S.of(context).pleaseEnterNewPassword,
                          obscureTextRx: controller.setObscure,
                          inputFormatter: [CustomInputFormatter.noLeadingSpace(maxLength: 20)],
                          onToggleObscure: controller.passwordToggleObscure,
                          isPassword: true,
                        ),
                      ),
                      SizedBox(height: SizeConfig.getHeight(32)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(40)),
                        child: AppTextField(
                          label: S.of(context).reenterPassword,
                          controller: controller.confirmPasswordController,
                          hintText: S.of(context).pleaseConfirmYourPassword,
                          obscureTextRx: controller.confirmObscure,
                          isPassword: true,
                          inputFormatter: [CustomInputFormatter.noLeadingSpace(maxLength: 20)],
                          onToggleObscure: controller.confirmPasswordToggleObscure,
                        ),
                      ),
                      SizedBox(height: SizeConfig.getHeight(100)),
                      // some space at bottom so scroll can reach button,
                    ],
                  ),
                ),
              ),

              CustomButton(
                text:  S.of(context).setPassword,
                onPressed: () {
                  if (controller.validatePasswords()) {
                    controller.setPasswordCall();
                  }
                },
              ),
              // Center(
              //   child: SizedBox(
              //     width: SizeConfig.getWidth(357),
              //     height: SizeConfig.getHeight(71.71),
              //     child: ElevatedButton(
              //       style: ButtonStyle(
              //         backgroundColor: WidgetStateProperty.all(AppColors.primaryVariant),
              //         shape: WidgetStateProperty.all(
              //           RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              //         ),
              //       ),
              //       onPressed: () {
              //         if (controller.validatePasswords()) {
              //           controller.setPasswordCall();
              //         }
              //       },
              //       child: Text(
              //         S.of(context).setPassword,
              //         style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white),
              //       ),
              //     ),
              //   ),
              // ),
              SizedBox(height: SizeConfig.getHeight(32)),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/login_screen/controllers/login_screen_controller.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/core/utils/validations_file.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/auth_header.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';
import 'package:nas_iii/presentation/widgets/common_form_text_field.dart';

class ForgetPasswordScreen extends GetView<LoginScreenController> {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Form(
        key: controller.forgetPasswordFormKey,
        child: Container(
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LogoHeaderCard(showCenterText: true, centerText: S.of(context).forgotPassword),
              Expanded(
                flex: 2,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: SizeConfig.getHeight(48)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(40)),
                        child: FittedBox(
                          child: Text(
                            S.of(context).enterTheEmailAddressToSendCode,
                            style: Theme.of(
                              context,
                            ).textTheme.titleLarge?.copyWith(color: AppColors.textFieldColor),
                          ),
                        ),
                      ),
                      SizedBox(height: SizeConfig.getHeight(32)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(40)),
                        child: AppTextField(
                          label: S.current.emailAddress,
                          controller: controller.forgetEmailController,
                          hintText: S.current.enterYourEmail,
                          validator: (value) => AppValidator.validateEmail(value),
                        ),
                      ),
                    ],
                  ),
                ),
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
              //         controller.onForgetPassword();
              //       },
              //       child: Text(
              //         S.of(context).sendCode,
              //         style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white),
              //       ),
              //     ),
              //   ),
              // ),

              CustomButton(
                text: S.of(context).sendCode,
                onPressed: () {
                  controller.onForgetPassword();
                },
              ),
              SizedBox(height: SizeConfig.getHeight(32)),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/login_screen/controllers/login_screen_controller.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/custom_text_formater.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/core/utils/validations_file.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/auth_header.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';
import 'package:nas_iii/presentation/widgets/common_form_text_field.dart';

class VerificationScreen extends GetView<LoginScreenController> {
  final String? email;
  final bool? isForgetPassword;

  const VerificationScreen(this.email, {super.key, this.isForgetPassword = false});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.white, // keep white
        systemNavigationBarDividerColor: Colors.white,
        systemNavigationBarContrastEnforced: false,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Form(
        key: controller.verificationKey,
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Scaffold(
            resizeToAvoidBottomInset: false,
            body: Container(
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LogoHeaderCard(showCenterText: true, centerText: S.of(context).verification),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: SizeConfig.getHeight(48)),
                          Center(
                            child: RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: S.of(context).enterThe6digitCodeWeSentTon,
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      color: AppColors.textFieldColor,
                                      fontSize: SizeConfig.getTextSize(16),
                                    ),
                                  ),
                                  TextSpan(
                                    text: controller.maskEmail(email ?? ''),
                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontSize: SizeConfig.getTextSize(16),
                                    ),
                                  ),
                                  // TextSpan(
                                  //   text: ' or ',
                                  //   style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  //     color: AppColors.textFieldColor,
                                  //     fontSize: SizeConfig.getTextSize(16),
                                  //   ),
                                  // ),
                                  // TextSpan(
                                  //   text: '(***) ****890',
                                  //   style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  //     color: AppColors.textFieldColor,
                                  //     fontSize: SizeConfig.getTextSize(16),
                                  //   ),
                                  // ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: SizeConfig.getHeight(32)),

                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(40)),
                            child: AppTextField(
                              label: S.of(context).verificationCode,
                              controller: controller.verificationCode,
                              hintText: S.of(context).enter6digitCode,
                              validator: (value) => AppValidator.validateNotEmpty(value),
                              inputFormatter: [CustomInputFormatter.noSpaces(maxLength: 6)],
                              keyboardType: const TextInputType.numberWithOptions(
                                signed: false,
                                decimal: false,
                              ),
                            ),
                          ),

                          SizedBox(height: SizeConfig.getHeight(18)),

                          // Padding(
                          //   padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(40)),
                          //   child: GestureDetector(
                          //     onTap: () {
                          //       controller.onResendCode(email);
                          //     },
                          //     child: Text(
                          //       'Send a New Code',
                          //       style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          //         color: AppColors.forgetPassword,
                          //         fontSize: SizeConfig.getTextSize(16),
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(40)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Obx(() {
                                  if (controller.remainingSeconds.value > 1) {
                                    final minutes = (controller.remainingSeconds.value ~/ 60)
                                        .toString()
                                        .padLeft(2, '0');
                                    final seconds = (controller.remainingSeconds.value % 60)
                                        .toString()
                                        .padLeft(2, '0');
                                    return Text(
                                      S.of(context).resendAvailableIn('$minutes:$seconds'),
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        color: AppColors.textFieldColor,
                                        fontSize: SizeConfig.getTextSize(14),
                                      ),
                                    );
                                  } else {
                                    return GestureDetector(
                                      onTap: () => controller.onResendCode(email),
                                      child: Text(
                                        S.of(context).sendANewCode,
                                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                          color: AppColors.forgetPassword,
                                          fontSize: SizeConfig.getTextSize(16),
                                        ),
                                      ),
                                    );
                                  }
                                }),
                              ],
                            ),
                          ),

                          SizedBox(height: SizeConfig.getHeight(18)),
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
                  //         controller.verifyCode(email, isForgetPassword);
                  //       },
                  //       child: Text(
                  //         S.of(context).verify,
                  //         style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white),
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  CustomButton(
                    text: S.of(context).verify,
                    onPressed: () {
                      controller.verifyCode(email, isForgetPassword);
                    },
                  ),
                  SizedBox(height: SizeConfig.getHeight(32)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

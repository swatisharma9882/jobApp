
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/onboarding_profile/controllers/onboarding_profile_controller.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/core/utils/validations_file.dart';
import 'package:nas_iii/gen/assets.gen.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/auth_header.dart';
import 'package:nas_iii/presentation/widgets/common_country_picker.dart';
import 'package:nas_iii/presentation/widgets/common_form_text_field.dart';
import 'package:nas_iii/presentation/widgets/common_image_view.dart';

class OnboardingProfileView extends GetView<OnboardingProfileController> {
  const OnboardingProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.white,
        systemNavigationBarDividerColor: Colors.white,
        systemNavigationBarContrastEnforced: false,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          body: Form(
            key: controller.userInfoFormKey,
            child: Container(
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LogoHeaderCard(showCenterText: true, centerText: 'Sign Up'),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: SizeConfig.getWidth(40),
                        left: SizeConfig.getWidth(40),
                        top: SizeConfig.getHeight(32),
                      ),
                      child: SingleChildScrollView(
                        // padding: EdgeInsets.only(
                        //   bottom: math.max(
                        //     MediaQuery.of(context).viewInsets.bottom - SizeConfig.getHeight(40),
                        //     10,
                        //   ),
                        // ),
                        child: Obx(() {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  CustomCachedImage(
                                    file: controller.authPickedPhotoFile.value,
                                    imageUrl: controller.authPickedPhotoFile.value == null
                                        ? controller.response?.data?.profilePhoto ?? ''
                                        : null,
                                    isCircle: true,
                                    width: SizeConfig.getHeight(114),
                                    height: SizeConfig.getHeight(114),
                                  ),
                                  // Positioned(
                                  //   bottom: 4,
                                  //   right: 4,
                                  //   child: GestureDetector(
                                  //     onTap: () async {
                                  //       controller.authPickPhotoFile(context);
                                  //     },
                                  //     child: Container(
                                  //       padding: const EdgeInsets.all(6),
                                  //       decoration: BoxDecoration(
                                  //         color: Colors.white,
                                  //         shape: BoxShape.circle,
                                  //         boxShadow: [
                                  //           BoxShadow(
                                  //             color: Colors.black26,
                                  //             blurRadius: 4,
                                  //             offset: Offset(0, 2),
                                  //           ),
                                  //         ],
                                  //       ),
                                  //       child: Icon(
                                  //         Icons.edit, // or Icons.camera_alt
                                  //         size: 20,
                                  //         color: Colors.blue,
                                  //       ),
                                  //     ),
                                  //   ),
                                  // ),
                                ],
                              ),
                              SizedBox(height: SizeConfig.getHeight(14)),
                              Text(
                                controller.response?.data?.name ?? '',
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontSize: SizeConfig.responsiveTextSize(18),
                                ),
                              ),
                              SizedBox(height: SizeConfig.getHeight(4)),
                              Text(
                                controller.response?.data?.email ?? '',
                                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                  fontSize: SizeConfig.responsiveTextSize(14),
                                ),
                              ),
                              SizedBox(height: SizeConfig.getHeight(24)),
                              PhoneFieldWithCountryPicker(
                                key: controller.authPhoneFieldKey,
                                phoneController: controller.authMobileController,
                                hintText: S.of(context).chooseYourCountry,
                              ),

                              SizedBox(height: SizeConfig.getHeight(28)),
                              AppTextField(
                                label: S.of(context).uploadId,
                                hintText: S.of(context).uploadYourId,
                                controller: TextEditingController(
                                  text: controller.authUploadedIdFileName.value,
                                ),
                                readOnly: true,
                                validator: (value) => AppValidator.validateNotEmpty(value),
                                suffixIcon: GestureDetector(
                                  behavior: HitTestBehavior.translucent,
                                  onTap: () => controller.authPickIdFile(context),
                                  child: SvgPicture.asset(Assets.svgs.camera),
                                ),
                              ),
                              SizedBox(height: SizeConfig.getHeight(28)),
                              Builder(
                                builder: (fieldContext) {
                                  return AppTextField(
                                    onTap: () {
                                      Future.delayed(const Duration(milliseconds: 500), () {
                                        final RenderObject? object = fieldContext
                                            .findRenderObject();
                                        if (object is RenderBox) {
                                          final position = object.localToGlobal(Offset.zero);
                                          final screenHeight = MediaQuery.of(context).size.height;

                                          if (position.dy > screenHeight * 0.5) {
                                            Scrollable.ensureVisible(
                                              fieldContext,
                                              alignment: 0.01,
                                              duration: const Duration(milliseconds: 500),
                                            );
                                          }
                                        }
                                      });
                                    },
                                    label: S.of(context).writeSomethingAboutYourself,
                                    controller: controller.authBioController,
                                    hintText: S.of(context).typeHere,
                                  );
                                },
                              ),
                              SizedBox(height: SizeConfig.getHeight(28)),

                              Center(
                                child: SizedBox(
                                  width: SizeConfig.getWidth(357),
                                  height: SizeConfig.getHeight(71.71),
                                  child: ElevatedButton(
                                    style: ButtonStyle(
                                      backgroundColor: WidgetStateProperty.all(
                                        AppColors.primaryVariant,
                                      ),
                                      shape: WidgetStateProperty.all(
                                        RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(30),
                                        ),
                                      ),
                                    ),
                                    onPressed: () {
                                      controller.socialSignup();
                                    },
                                    child: Text(
                                      S.current.continue_button,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleLarge?.copyWith(color: Colors.white),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: SizeConfig.getHeight(18)),
                            ],
                          );
                        }),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

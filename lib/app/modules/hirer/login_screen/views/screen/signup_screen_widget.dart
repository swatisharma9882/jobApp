import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/login_screen/controllers/login_screen_controller.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/core/utils/validations_file.dart';
import 'package:nas_iii/gen/assets.gen.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';
import 'package:nas_iii/presentation/widgets/common_country_picker.dart';
import 'package:nas_iii/presentation/widgets/common_form_text_field.dart';
import 'package:nas_iii/presentation/widgets/common_terms_and_condition.dart';

class SignupViewWidget extends GetView<LoginScreenController> {
  final VoidCallback? onUploadID;
  final VoidCallback? onUploadPhoto;
  final String uploadedIdFile;
  final String uploadedPhotoFile;
  final Rx<String> name = ''.obs;

  SignupViewWidget({
    super.key,
    required this.uploadedIdFile,
    required this.uploadedPhotoFile,
    this.onUploadID,
    this.onUploadPhoto,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.getWidth(40),
        // vertical: SizeConfig.getHeight(14),
      ),
      child: SingleChildScrollView(
        child: Obx(() {
          return Form(
            key: controller.signUpFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: SizeConfig.getHeight(32)),
                AppTextField(
                  focusNode: controller.firstNameFocus,

                  label: S.of(context).name,
                  controller: controller.firstNameController,
                  hintText: S.of(context).enterYourFirstName,
                  validator: (value) => AppValidator.validateName(value),
                ),
                SizedBox(height: SizeConfig.getHeight(28)),
                AppTextField(
                  label: S.of(context).lastName,
                  controller: controller.lastNameController,
                  hintText: S.of(context).enterYourLastName,
                  focusNode: controller.lastNameFocus,

                ),
                SizedBox(height: SizeConfig.getHeight(28)),
                AppTextField(
                  label: S.of(context).emailAddress,
                  controller: controller.emailController,
                  hintText: S.of(context).enterYourEmail,
                  focusNode: controller.emailFocus,

                  validator: (value) => AppValidator.validateEmail(value),
                ),
                SizedBox(height: SizeConfig.getHeight(28)),

                PhoneFieldWithCountryPicker(
                  key: controller.phoneFieldKey,
                  phoneController: controller.mobileController,
                  hintText: S.of(context).chooseYourCountry,
                  focusNode: controller.phoneFocus,

                ),
                SizedBox(height: SizeConfig.getHeight(28)),
                AppTextField(
                  label: S.of(context).uploadId,
                  hintText: S.of(context).uploadYourId,
                  controller: controller.uploadedIdController,
                  readOnly: true,
                  validator: (value) => AppValidator.validateNotEmpty(value),
                  suffixIcon: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () => controller.pickIdFile(context),
                    child: SvgPicture.asset(Assets.svgs.camera),
                  ),
                ),
                SizedBox(height: SizeConfig.getHeight(28)),
                AppTextField(
                  label: S.of(context).uploadPhoto,
                  hintText: S.of(context).uploadYourPhoto,
                  readOnly: true,
                  validator: (value) => AppValidator.validateNotEmpty(value),

                  controller: controller.uploadedPhotoController,
                  suffixIcon: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () => controller.pickPhotoFile(context),
                    child: SvgPicture.asset(Assets.svgs.camera),
                  ),
                ),
                SizedBox(height: SizeConfig.getHeight(28)),
                AppTextField(
                  label: S.of(context).writeSomethingAboutYourself,
                  controller: controller.bioController,
                  hintText: S.of(context).typeHere,
                  focusNode: controller.bioFocus,
                  maxLine: 3,


                ),

                SizedBox(height: SizeConfig.getHeight(14)),
                TermsCheckbox(
                  normalText: S.of(context).byContinuingIAcceptThe,
                  linkText: S.of(context).termsAndConditionsPrivacyPolicy,
                  value: controller.isTermAndConditionCheck,
                  showError: controller.isTermAndConditionCheckShowError.value,
                  errorMessage: S.of(context).pleaseAcceptTermsAndConditionPrivacyPolicy,
                  onChanged: (_) => controller.toggleTermsAndCondition(),
                  onTapLink: () => controller.openPrivacyPolicy(),
                  // onTapLink: () async {
                  //   Get.to(() => WebPage(url: ApiConstants.privacyUrl))?.then((_){
                  //    controller.setStatusBarTheme();
                  //   });
                  // },
                ),
                SizedBox(height: SizeConfig.getHeight(32)),
                CustomButton(
                  text: S.of(context).continue_button,
                  onPressed: () {
                    controller.submitSignup();
                  },
                ),
                SizedBox(height: SizeConfig.getHeight(32)),
              ],
            ),
          );
        }),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/job_post_screen/controllers/job_post_screen_controller.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/core/utils/validations_file.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';
import 'package:nas_iii/presentation/widgets/extension_files.dart';
import 'package:nas_iii/presentation/widgets/profile_header.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../generated/assets.dart' as Assests;
import 'screens/select_location_screen.dart';

class JobPostScreenView extends GetView<JobPostScreenController> {
  const JobPostScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    controller.keyboardHeight.value = MediaQuery.of(context).viewInsets.bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.white, // keep white
        systemNavigationBarDividerColor: Colors.white,
        systemNavigationBarContrastEnforced: false,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Theme.of(context).primaryColor,
        body: Form(
          key: controller.jobFormKey,
          child: Obx(() {
            return GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: Stack(
                children: [
                  Column(
                    children: [
                      ProfileHeader(
                        userProfile: controller.userProfile,
                        lable: S.of(context).noWorries(controller.customerName),
                        customerName: Rx(S.of(context).letsGetYouANlifestyleAssistant),
                        description: null,
                        showDrawerIcon: false,
                      ),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.customSurfaceColor,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(SizeConfig.getHeight(22)),
                              topRight: Radius.circular(SizeConfig.getHeight(22)),
                            ),
                          ),
                          padding: EdgeInsets.only(
                            left: SizeConfig.getWidth(40),
                            right: SizeConfig.getWidth(40),
                            top: SizeConfig.getHeight(24),
                          ),
                          child: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            padding: EdgeInsets.only(bottom: controller.keyboardHeight.value ?? 0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Center(
                                  child: Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: SizeConfig.getWidth(20),
                                      vertical: SizeConfig.getHeight(14),
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(SizeConfig.getWidth(20)),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          S.of(context).tellUsWhatYouNeedHelpWith,
                                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                            color: AppColors.homeSubTextColor,
                                            fontSize: SizeConfig.responsiveTextSize(14),
                                          ),
                                        ),
                                        SizedBox(height: SizeConfig.getHeight(10)),
                                        TextFormField(
                                          textCapitalization: TextCapitalization.sentences,

                                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                            color: AppColors.darkGrey,
                                            fontSize: SizeConfig.responsiveTextSizeDiff(18),
                                          ),
                                          validator: (value) =>
                                              AppValidator.validateNotEmpty(value),
                                          decoration: InputDecoration(
                                            hintText: S.of(context).enterYourJobTitle,
                                            hintStyle: Theme.of(context).textTheme.titleSmall
                                                ?.copyWith(
                                                  color: AppColors.homeSubTextColor,
                                                  fontSize: SizeConfig.responsiveTextSize(14),
                                                ),
                                            contentPadding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 14,
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(10),
                                              // rounded rectangle
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade200,
                                                width: 1, // border width
                                              ),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade200,
                                                width: 1,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade200,
                                                width: 2,
                                              ), // highlight on focus
                                            ),
                                          ),
                                          keyboardType: TextInputType.text,
                                          inputFormatters: [],
                                          controller: controller.titleEditController,
                                        ),
                                        SizedBox(height: SizeConfig.getHeight(14)),
                                        TextFormField(
                                          focusNode: controller.descriptionFocusNode,
                                          textCapitalization: TextCapitalization.sentences,

                                          validator: (value) =>
                                              AppValidator.validateNotEmpty(value),
                                          controller: controller.descriptionEditController,
                                          minLines: 4,
                                          maxLines: 8,
                                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                            color: AppColors.darkGrey,
                                            fontWeight: FontWeight.w500,
                                            fontSize: SizeConfig.responsiveTextSizeDiff(18),
                                          ),
                                          decoration: InputDecoration(
                                            hintText: S
                                                .of(context)
                                                .tellUsABitMoreAboutYourRequestSoYour,
                                            hintStyle: Theme.of(context).textTheme.titleSmall
                                                ?.copyWith(
                                                  color: AppColors.homeSubTextColor,
                                                  fontSize: SizeConfig.responsiveTextSizeDiff(14),
                                                ),
                                            contentPadding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 14,
                                            ),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade200,
                                                width: 1,
                                              ),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade200,
                                                width: 1,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade200,
                                                width: 2,
                                              ),
                                            ),
                                          ),
                                          keyboardType: TextInputType.text,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(height: SizeConfig.getHeight(12)),
                                Obx(() {
                                  final isEnabled =
                                      controller.locationController.hasLocationPermission.value &&
                                      controller.locationController.isLocationServiceEnabled.value;
                                  return GestureDetector(
                                    onTap: isEnabled
                                        ? () {
                                            controller.descriptionFocusNode.unfocus();
                                            Get.to(() => const SelectLocationScreen())?.then((_) {
                                              controller.setLocationData();
                                            });
                                          }
                                        : () => controller.locationController.getPermission(),
                                    child: Opacity(
                                      opacity: isEnabled ? 1.0 : 0.5,
                                      child: Center(
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            vertical: SizeConfig.getHeight(14),
                                            horizontal: SizeConfig.getWidth(22),
                                          ),
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(24),
                                          ),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              SvgPicture.asset(
                                                Assets.svgs.locationJobIcon,
                                                width: SizeConfig.getWidth(22),
                                                height: SizeConfig.getHeight(22),
                                              ),
                                              SizedBox(width: SizeConfig.getWidth(12)),
                                              Flexible(
                                                child: Text(
                                                  controller.address.value?.shortenFileName(
                                                        maxLength: 35,
                                                      ) ??
                                                      (isEnabled
                                                          ? S.of(context).setLocation
                                                          : S.of(context).enableLocationToContinue),
                                                  style: Theme.of(context).textTheme.bodyMedium
                                                      ?.copyWith(
                                                        color: isEnabled
                                                            ? AppColors.darkGrey
                                                            : Colors.grey.shade500,
                                                        fontSize: SizeConfig.responsiveTextSize(15),
                                                      ),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }),

                                SizedBox(height: SizeConfig.getHeight(24)),
                                GestureDetector(
                                  onTap: () {
                                    controller.pickPhotoFile(context);
                                  },
                                  child: Center(
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 14,
                                        horizontal: SizeConfig.getWidth(22),
                                      ),
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(24),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          SvgPicture.asset(
                                            Assets.svgs.cameraJobIcon,
                                            width: SizeConfig.getWidth(22),
                                            height: SizeConfig.getHeight(22),
                                          ),
                                          SizedBox(width: SizeConfig.getWidth(12)),
                                          Flexible(
                                            child: Text(
                                              maxLines: 1,
                                              controller.imagePath.value?.shortenFileName(
                                                    maxLength: 20,
                                                  ) ??
                                                  S.of(context).addPicturesOptional,
                                              style: Theme.of(context).textTheme.bodyMedium
                                                  ?.copyWith(
                                                    color: AppColors.darkGrey,
                                                    fontSize: SizeConfig.responsiveTextSize(15),
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: SizeConfig.getHeight(24)),
                                Center(
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: SizeConfig.getHeight(14),
                                      horizontal: SizeConfig.getWidth(18),
                                    ),
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(24),
                                    ),

                                    child: Builder(
                                      builder: (fieldContext) {
                                        return TextFormField(
                                          focusNode: controller.amountFocusNode,
                                          onTap: () {
                                            Future.delayed(const Duration(milliseconds: 500), () {
                                              final RenderObject? object = fieldContext.findRenderObject();
                                              if (object is RenderBox) {
                                                final position = object.localToGlobal(Offset.zero);
                                                final screenHeight = MediaQuery.of(
                                                  context,
                                                ).size.height;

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
                                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                            color: AppColors.darkGrey,
                                            fontSize: SizeConfig.responsiveTextSize(15),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          controller: controller.moneyOfferedEditController,
                                          keyboardType: const TextInputType.numberWithOptions(
                                            decimal: true,
                                          ),
                                          validator: (value) => AppValidator.validateAmount(value),
                                          decoration: InputDecoration(
                                            isCollapsed: true,
                                            hintText: S
                                                .of(context)
                                                .howMuchAreYouWillingToRewardYourLifestyleAssistant,
                                            hintStyle: Theme.of(context).textTheme.bodyMedium
                                                ?.copyWith(
                                                  color: AppColors.darkGrey,
                                                  fontSize: SizeConfig.getTextSize(14),
                                                ),
                                            hintMaxLines: 2,
                                            contentPadding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 14,
                                            ),
                                            border: InputBorder.none,
                                            suffix: Text(
                                              S.of(context).jd,
                                              style: Theme.of(context).textTheme.titleMedium
                                                  ?.copyWith(color: AppColors.textFieldColor),
                                            ),
                                          ),
                                          textAlign: TextAlign.start,
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                                            LengthLimitingTextInputFormatter(5),
                                          ],
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                SizedBox(height: SizeConfig.getHeight(24)),
                                CustomButton(
                                  text: S.of(context).confirm,
                                  onPressed: () {
                                    controller.amountFocusNode.unfocus();
                                    controller.onCreateJob();
                                  },
                                ),
                                SizedBox(height: SizeConfig.getHeight(32)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}

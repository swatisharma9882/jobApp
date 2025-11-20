import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/assistance_profile_screen/views/screens/assistance_header.dart';
import 'package:nas_iii/app/modules/user/job_review_screen/controllers/job_review_screen_controller.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/app_drawer_top_view/app_drawer_top_screen.dart';
import 'package:nas_iii/presentation/widgets/app_drawer_top_view/app_drawer_top_screen_controller.dart';
import 'package:nas_iii/presentation/widgets/common_image_view.dart';
import 'package:nas_iii/presentation/widgets/common_top_sheet.dart';
import 'package:nas_iii/presentation/widgets/ratting_card.dart';

class JobReviewWidget extends GetView<JobReviewScreenController> {
  const JobReviewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Obx(() {
              return AssistanceHeader(
                greeting: controller.shouldProfile.value
                    ? controller.profileResponse.value?.name ?? ''
                    : controller.jobDetails.value?.jobData?.hirer?.name ?? '',
                isDrawer: true,
                onDrawerTap: () {
                  TopSheet.show(
                    context: context,
                    height: SizeConfig.getHeight(328),
                    borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
                    child: GetBuilder<AppDrawerTopScreenController>(
                      init: AppDrawerTopScreenController(),
                      builder: (_) => const AppDrawerTopScreen(),
                    ),
                  ).then((_) {
                    controller.setStatusBarTheme();
                  });
                },
              );
            }),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: SizeConfig.getHeight(686),
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                SizeConfig.getWidth(24),
                SizeConfig.getHeight(60),
                SizeConfig.getWidth(24),
                SizeConfig.getHeight(24),
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(SizeConfig.getHeight(34)),
                  topRight: Radius.circular(SizeConfig.getHeight(34)),
                ),
                boxShadow: [
                  BoxShadow(color: AppColors.darkGrey, blurRadius: 14, offset: const Offset(0, 2)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: SizeConfig.getHeight(22),
                children: [
                  SizedBox(height: SizeConfig.getHeight(22)),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: SizeConfig.getHeight(12)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          controller.shouldProfile.value
                              ? controller.profileResponse.value?.rating?.toStringAsFixed(1) ?? ''
                              : controller.jobDetails.value?.jobData?.hirer?.rating.toStringAsFixed(
                                      1,
                                    ) ??
                                    '',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: SizeConfig.responsiveTextSize(20),
                            color: AppColors.darkGrey,
                          ),
                        ),
                        SizedBox(width: 8),
                        StarRatingCard(
                          rating: controller.shouldProfile.value
                              ? controller.profileResponse.value?.rating ?? 0
                              : controller.jobDetails.value?.jobData?.hirer?.rating ?? 0,
                          size: SizeConfig.getHeight(26),
                        ),
                      ],
                    ),
                  ),

                  _subMainTextColumn(
                    context,
                    subText: S.of(context).emailId,
                    mainText: controller.shouldProfile.value
                        ? controller.profileResponse.value?.email ?? ''
                        : controller.jobDetails.value?.jobData?.hirer?.email ?? '',
                  ),

                  _subMainTextColumn(
                    context,
                    subText: S.of(context).mobileNumber,
                    mainText: controller.shouldProfile.value
                        ? controller.profileResponse.value?.mobile ?? ''
                        : controller.jobDetails.value?.jobData?.hirer?.mobile ?? '',
                  ),

                  if (!controller.shouldProfile.value)
                    _subMainTextColumn(
                      context,
                      subText: S.of(context).needHelpWith,
                      mainText: controller.jobDetails.value?.jobData?.title ?? '',
                    ),

                  _subMainTextColumn(
                    context,
                    subText: S.of(context).description,
                    mainText: controller.shouldProfile.value
                        ? controller.profileResponse.value?.bio ?? ''
                        : controller.jobDetails.value?.jobData?.description ?? '',
                  ),
                  SizedBox(height: SizeConfig.getHeight(28)),
                ],
              ),
            ),
          ),

          Positioned(
            top: SizeConfig.getHeight(114),
            child: CustomCachedImage(
              imageUrl: controller.shouldProfile.value
                  ? controller.profileResponse.value?.profilePhoto
                  : controller.jobDetails.value?.jobData?.hirer?.profilePhoto ?? '',
              isCircle: true,
              width: SizeConfig.getHeight(190),
              height: SizeConfig.getHeight(190),
            ),
          ),
        ],
      );
    });
  }

  /// Returns a Column with subText (grey) and mainText (black)
  Widget _subMainTextColumn(
    BuildContext context, {
    required String subText,
    required String mainText,
  }) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: SizeConfig.getHeight(3),
      children: [
        Text(
          subText,
          style: theme.textTheme.titleLarge?.copyWith(fontSize: SizeConfig.responsiveTextSize(16)),
        ),

        Text(
          mainText,
          style: theme.textTheme.labelSmall?.copyWith(
            fontSize: SizeConfig.responsiveTextSize(16),
            color: AppColors.homeSubTextColor,
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/assistance_profile_screen/controllers/assistance_profile_screen_controller.dart';
import 'package:nas_iii/app/modules/hirer/assistance_profile_screen/views/screens/assistance_header.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/model/response_model/applied_assistance_list_response.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/app_drawer_top_view/app_drawer_top_screen.dart';
import 'package:nas_iii/presentation/widgets/app_drawer_top_view/app_drawer_top_screen_controller.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';
import 'package:nas_iii/presentation/widgets/common_image_view.dart';
import 'package:nas_iii/presentation/widgets/common_top_sheet.dart';
import 'package:nas_iii/presentation/widgets/ratting_card.dart';
import '../../../../../../generated/assets.dart' as Assests;

class AssistanceProfileWidget extends GetView<AssistanceProfileScreenController> {
  final AcceptedUsers? acceptedUsers;

  const AssistanceProfileWidget({super.key, required this.acceptedUsers});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Obx(() {
            return Align(
              alignment: Alignment.topCenter,
              child: AssistanceHeader(
                greeting: controller.name.value,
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
              ),
            );
          }),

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
                spacing: SizeConfig.getHeight(18),
                children: [
                  SizedBox(height: SizeConfig.getHeight(18)),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        (acceptedUsers?.rating ?? 0).toStringAsFixed(1),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: SizeConfig.responsiveTextSize(18),
                          color: AppColors.darkGrey,
                        ),
                      ),
                      SizedBox(width: SizeConfig.getWidth(8)),
                      StarRatingCard(
                        rating: acceptedUsers?.rating ?? 0,
                        size: SizeConfig.getHeight(32),
                      ),
                    ],
                  ),

                  Text(
                    S.of(context).aboutAcceptedusersname(acceptedUsers?.name ?? '_'),
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(fontSize: SizeConfig.responsiveTextSize(16)),
                    maxLines: 1,
                  ),

                  Row(
                    spacing: SizeConfig.getWidth(8),
                    children: [
                      Image.asset(
                        Assests.Assets.imagesLocationIcon,
                        scale: 4.5,
                        color: AppColors.iconColor,
                      ),
                      Text(
                        acceptedUsers?.formattedDistance ?? '_',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.darkGrey,
                          fontSize: SizeConfig.responsiveTextSize(16),
                        ),
                      ),
                    ],
                  ),

                  Text(
                    S.of(context).bio,
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(fontSize: SizeConfig.getTextSize(16)),
                  ),

                  Text(
                    acceptedUsers?.bio ?? '_',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.homeSubTextColor,
                      fontSize: SizeConfig.responsiveTextSize(16),
                    ),
                    maxLines: 5,
                    overflow: TextOverflow.ellipsis,
                  ),

                  Text(
                    S.of(context).otherInformation,
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(fontSize: SizeConfig.getTextSize(16)),
                  ),

                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          S.of(context).totalJobsAccomplished,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.homeSubTextColor,
                            fontSize: SizeConfig.getTextSize(15),
                            height: 1.4,
                          ),
                        ),
                      ),
                      Text(
                        acceptedUsers?.totalJobsCompleted.toString() ?? '',
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(fontSize: SizeConfig.getTextSize(15)),
                      ),
                    ],
                  ),
                  SizedBox(height: 3),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          S.of(context).similarJobsDone,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.homeSubTextColor,
                            fontSize: SizeConfig.getTextSize(15),
                            height: 1.4,
                          ),
                        ),
                      ),
                      Text(
                        acceptedUsers?.similerJobs.toString() ?? '',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.darkGrey,
                          fontWeight: FontWeight.w600,
                          fontSize: SizeConfig.getTextSize(16),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: SizeConfig.getHeight(28)),
                ],
              ),
            ),
          ),

          // Avatar in center of both
          Positioned(
            top: SizeConfig.getHeight(114),
            child: CustomCachedImage(
              imageUrl: acceptedUsers?.profilePhoto,
              isCircle: true,
              width: SizeConfig.getHeight(190),
              height: SizeConfig.getHeight(190),
            ),
          ),
          Positioned(
            bottom: SizeConfig.getHeight(32),
            child: CustomButton(
              text: S.of(context).selectAssistant,
              onPressed: () {
                Get.back(result: true);
              },
            ),
          ),
        ],
      ),
    );
  }
}

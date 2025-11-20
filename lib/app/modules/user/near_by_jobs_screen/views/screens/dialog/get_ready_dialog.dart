import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/user/near_by_jobs_screen/controllers/near_by_jobs_screen_controller.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';

class GetReadyDialog extends GetView<NearByJobsScreenController> {
  const GetReadyDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: SizeConfig.getHeight(80)),
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
        width: SizeConfig.getWidth(344),
        height: SizeConfig.getHeight(290),
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.getWidth(20),
          vertical: SizeConfig.getHeight(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            SizedBox(height: SizeConfig.getHeight(22)),
            FittedBox(
              child: Text(
                S.of(context).getReadyForYourNextJob,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: SizeConfig.responsiveTextSize(18),
                  color: AppColors.darkGrey,
                ),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(12)),
            Padding(
              padding: EdgeInsets.symmetric(vertical: SizeConfig.getHeight(14)),
              child: Text(
                S.of(context).tapABubbleLendAHandGrabAReward,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: SizeConfig.responsiveTextSize(16),
                  color: AppColors.textFieldColor,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(12)),

            Expanded(
              child: Obx(() {
                final isEnabled =
                    controller.locationController.hasLocationPermission.value &&
                    controller.locationController.isLocationServiceEnabled.value;

                return CustomButton(
                  height: SizeConfig.getHeight(59),
                  textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: SizeConfig.getTextSize(14),
                    color: Colors.white,
                  ),
                  text: S.of(context).getStarted,
                  onPressed: isEnabled
                      ? () {
                          Get.back();
                        }
                      : () {
                          controller.locationController.getPermission();
                        },
                  backgroundColor: isEnabled ? AppColors.darkGreen : Colors.grey.shade400,
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

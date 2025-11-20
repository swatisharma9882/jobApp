import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/user/near_by_jobs_screen/controllers/near_by_jobs_screen_controller.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/assets.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';

class TakeJobDialog extends GetView<NearByJobsScreenController> {
  const TakeJobDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: SizeConfig.getHeight(60)),
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
        width: SizeConfig.getWidth(347),
        height: SizeConfig.getHeight(365),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                color: AppColors.dialogHeaderColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(18),
                  topRight: Radius.circular(18),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(Assets.imagesGreenDot, scale: 4),
                      SizedBox(width: SizeConfig.getWidth(22)),
                      Image.asset(Assets.imagesYellowDot, scale: 4),
                      SizedBox(width: SizeConfig.getWidth(22)),
                      Image.asset(Assets.imagesBlueDot, scale: 4),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: SizeConfig.getHeight(18)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(22)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).pleaseWait,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: SizeConfig.responsiveTextSize(18),
                      color: Colors.black54,
                    ),
                  ),
                  SizedBox(height: SizeConfig.getHeight(12)),
                  Text(
                    S.of(context).hangTightTheUserIsCheckingOutYourProfileWell,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: SizeConfig.responsiveTextSize(15),
                      color: AppColors.textFieldColor,
                    ),
                    textAlign: TextAlign.start,
                    maxLines: 5,
                  ),
                ],
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(12)),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: SizeConfig.getHeight(38)),
                child: CustomButton(
                  height: SizeConfig.getHeight(59),
                  textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: SizeConfig.getTextSize(14),
                    color: Colors.white,
                  ),
                  text: S.of(context).goToJobsReviewPage,
                  onPressed: () {
                    Get.back();
                    Get.offNamed(
                      Routes.JOB_REVIEW_SCREEN,
                      arguments: {'id': controller.updatedJobId.value},
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(8)),
          ],
        ),
      ),
    );
  }
}

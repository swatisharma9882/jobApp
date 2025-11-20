import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/job_post_screen/controllers/job_post_screen_controller.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';

class JobSuccessDialog extends GetView<JobPostScreenController> {
  const JobSuccessDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: SizeConfig.getHeight(80)),
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
        width: SizeConfig.getWidth(344),
        height: SizeConfig.getHeight(425),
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
                  Text(
                    S.of(context).success,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: SizeConfig.responsiveTextSize(19),
                      color: AppColors.dialogHeaderTitleColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: SizeConfig.getHeight(8)),
                  Text(
                    S.of(context).yourRequestIsPosted,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 15),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(12)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20)),
              child: Text(
                S.of(context).pleaseWaitForNotifications,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: SizeConfig.responsiveTextSize(15),
                  color: AppColors.textFieldColor,
                ),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(12)),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: SizeConfig.getHeight(20)),
                child: CustomButton(
                  height: SizeConfig.getHeight(59),
                  textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: SizeConfig.responsiveTextSize(14),
                    color: Colors.white,
                  ),
                  text: S.of(context).goToAssistantsReviewPage,
                  onPressed: () {
                    Get.back();
                    Get.offNamed(Routes.ASSISTANCE_LIST_SCREEN);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

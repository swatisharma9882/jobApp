import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/user/near_by_jobs_screen/controllers/near_by_jobs_screen_controller.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/model/response_model/near_by_job_response.dart';
import 'package:nas_iii/generated/assets.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';
import 'package:nas_iii/presentation/widgets/ratting_card.dart';

class PickingJobCard extends GetView<NearByJobsScreenController> {
  final Jobs job;

  const PickingJobCard({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final double iconHeight = SizeConfig.getHeight(65);
    final double iconWidth = SizeConfig.getWidth(55);
    final double imageSize = SizeConfig.getHeight(45);

    return Padding(
      padding: EdgeInsets.only(
        top: SizeConfig.getHeight(12),
        left: SizeConfig.getWidth(30),
        right: SizeConfig.getWidth(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,

        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: GestureDetector(
                  onTap: () {
                    Get.back();
                    Get.toNamed(Routes.JOB_REVIEW_SCREEN, arguments: {'id': job.sId ?? ''});
                  },
                  child: Text(
                    job.title ?? '',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontSize: SizeConfig.responsiveTextSize(22),
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                ),
              ),

              SizedBox(width: SizeConfig.getWidth(4)),
              Stack(
                children: [
                  Image.asset(Assets.imagesBlueLocationIcon, height: iconHeight, width: iconWidth),
                  Positioned(
                    top: iconHeight / 2.4 / 3,
                    left: 0,
                    right: 0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "JD",
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontSize: SizeConfig.responsiveTextSize(12),
                            color: AppColors.primary,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(12)),
                          child: Text(
                            (job.moneyOffered ?? 0).toStringAsFixed(1),
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontSize: SizeConfig.responsiveTextSize(8),
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),

          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  S.of(context).bywithvalue(job.hirer?.name ?? ''),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontSize: SizeConfig.responsiveTextSize(17),
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              SizedBox(width: SizeConfig.getWidth(18)),
              StarRatingCard(
                starCount: 5,
                rating: job.hirer?.rating?.toDouble() ?? 0,
                size: SizeConfig.getHeight(26),
              ),
              SizedBox(width: SizeConfig.getWidth(18)),
            ],
          ),

          SizedBox(height: SizeConfig.getHeight(32)),

          CustomButton(
            text: S.of(context).takeIt,
            onPressed: () async {
              await controller.onAcceptJob(job.sId ?? '');
            },
            height: SizeConfig.getHeight(65).clamp(50, 70),
            textStyle: theme.textTheme.titleMedium?.copyWith(
              fontSize: SizeConfig.responsiveTextSize(15),
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

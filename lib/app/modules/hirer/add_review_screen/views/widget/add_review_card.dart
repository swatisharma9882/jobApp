import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/model/response_model/unreviewed_jobs_response.dart';
import 'package:nas_iii/presentation/widgets/common_image_view.dart';
import 'package:nas_iii/presentation/widgets/ratting_card.dart';
import 'package:nas_iii/gen/assets.gen.dart';
import 'package:nas_iii/generated/l10n.dart';

class ReviewCard extends StatelessWidget {
  final UnreviewedJob reviewJob;
  final VoidCallback? onViewProfile;

  const ReviewCard({super.key, required this.reviewJob, this.onViewProfile});

  @override
  Widget build(BuildContext context) {

    return Container(
      // height: SizeConfig.screenWidth>800?SizeConfig.getHeight(400):SizeConfig.getHeight(340),
      width: SizeConfig.getWidth(360),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(SizeConfig.getWidth(32)),
        boxShadow: [
          BoxShadow(
            color: AppColors.darkGrey.withOpacity(0.1),
            blurRadius: 6,
            spreadRadius: 0,
            offset: const Offset(3, 0),
          ),
          BoxShadow(
            color: AppColors.darkGrey.withOpacity(0.1),
            blurRadius: 6,
            spreadRadius: 0,
            offset: const Offset(-3, 0),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          /// Card Body
          Container(
            padding: EdgeInsets.only(
              top: SizeConfig.getHeight(80),
              left: SizeConfig.getWidth(22),
              right: SizeConfig.getWidth(22),
              bottom: SizeConfig.getHeight(20),
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(SizeConfig.getWidth(32)),
            ),
            child: Column(
              spacing: SizeConfig.getHeight(8),
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: SizeConfig.getHeight(60)),
                /// Job Title
                Text(
                  reviewJob.isHirer
                      ? reviewJob.selectedAssistant?.name ?? '_'
                      : reviewJob.hirer?.name ?? '_',
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(fontSize: SizeConfig.responsiveTextSize(18)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                /// Star Rating Placeholder (User will give later)
                StarRatingCard(
                  rating: reviewJob.isHirer
                      ? reviewJob.selectedAssistant?.rating ?? 0
                      : reviewJob.hirer?.rating ?? 0,
                  size: SizeConfig.getHeight(24),
                ),

                /// Description
                Row(
                  spacing: SizeConfig.getWidth(4),
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      Assets.svgs.expertiesIcon,
                      width: SizeConfig.getWidth(22),
                      height: SizeConfig.getHeight(22),
                    ),
                    SizedBox(width: SizeConfig.getWidth(4)),
                    Flexible(
                      child: Text(
                        reviewJob.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.darkGrey,
                          fontSize: SizeConfig.responsiveTextSize(14),
                        ),
                      ),
                    ),
                  ],
                ),

                /// Optional Location Row
                Row(
                  spacing: SizeConfig.getWidth(4),
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      Assets.images.locationIcon.path,
                      scale: 5,
                      color: AppColors.iconColor,
                    ),
                    SizedBox(width: 4),
                    Text(
                      reviewJob.formattedDistance,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.darkGrey,
                        fontSize: SizeConfig.responsiveTextSize(14),
                      ),
                    ),
                  ],
                ),

                /// View Profile Button
                Expanded(
                  child: Row(
                    spacing: SizeConfig.getWidth(8),
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: onViewProfile,
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.black, width: 1.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(SizeConfig.getWidth(22)),
                            ),
                            padding: EdgeInsets.symmetric(vertical: SizeConfig.getHeight(12)),
                          ),
                          child: Text(
                            S.of(context).viewProfile,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontSize: SizeConfig.responsiveTextSize(14),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          /// Top Banner (Colored Header)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: SizeConfig.getHeight(80),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(SizeConfig.getWidth(32)),
                  topRight: Radius.circular(SizeConfig.getWidth(32)),
                ),
              ),
            ),
          ),

          /// Circular Profile Image
          Positioned(
            top: SizeConfig.getHeight(20),
            left: 0,
            right: 0,
            child: Align(
              alignment: Alignment.topCenter,
              child: CustomCachedImage(
                imageUrl: reviewJob.isHirer
                    ? reviewJob.selectedAssistant?.profilePhoto ?? ''
                    : reviewJob.hirer?.profilePhoto ?? '',
                isCircle: true,
                width: SizeConfig.getHeight(114),
                height: SizeConfig.getHeight(114),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

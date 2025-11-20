import 'package:flutter/material.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/model/response_model/unreviewed_jobs_response.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/extension_files.dart';
import 'package:readmore/readmore.dart';
import '../../../../../../core/themes/colors.dart';

class ReviewCard extends StatelessWidget {
  final UnreviewedJob review;

  const ReviewCard({super.key, required this.review});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      margin: EdgeInsets.symmetric(vertical: SizeConfig.getHeight(8)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey900,
            blurRadius: 16,
            spreadRadius: 1,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          spacing: SizeConfig.getWidth(12),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                review.isHirer
                    ? review.selectedAssistant?.profilePhoto ?? '_'
                    : review.hirer?.profilePhoto ?? '_',
                height: SizeConfig.getHeight(68),
                width: SizeConfig.getWidth(68),
                fit: BoxFit.cover,
              ),
            ),

            Flexible(
              child: Column(
                spacing: SizeConfig.getHeight(2),
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    S.of(context).forService,
                    style: Theme.of(
                      context,
                    ).textTheme.titleSmall?.copyWith(color: AppColors.lightGrey),
                  ),
                  Text(
                    review.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.lightGreenColor,
                      fontSize: SizeConfig.responsiveTextSize(18),
                    ),
                  ),

                  SizedBox(height: SizeConfig.getHeight(12)),

                  ReadMoreText(
                    review.isHirer
                        ? review.userReview?.comment.toString() ?? ''
                        : review.hirerReview?.comment.toString() ?? '',
                    trimMode: TrimMode.Line,
                    trimLines: 3,
                    colorClickableText: AppColors.primary,
                    trimCollapsedText: S.of(context).showMore,
                    trimExpandedText: S.of(context).showLess,
                    moreStyle: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: AppColors.primary),
                  ),

                  SizedBox(height: SizeConfig.getHeight(12)),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              review.isHirer
                                  ? review.selectedAssistant?.name ?? '_'
                                  : review.hirer?.name ?? '_',
                              style: Theme.of(
                                context,
                              ).textTheme.titleMedium?.copyWith(color: AppColors.onSurface),
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: SizeConfig.getHeight(4)),
                            Text(
                              review.createdAt.toFormattedDateTimeWithPm(),
                              style: Theme.of(
                                context,
                              ).textTheme.bodySmall?.copyWith(color: AppColors.onSurface),
                            ),
                          ],
                        ),
                      ),

                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star, color: AppColors.ratingStarColor, size: 18),
                          const SizedBox(width: 4),
                          Text(
                            review.isHirer
                                ? review.userReview?.rating.toString() ?? ''
                                : review.hirerReview?.rating.toString() ?? '',
                            style: Theme.of(
                              context,
                            ).textTheme.labelMedium?.copyWith(color: AppColors.onSurface),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

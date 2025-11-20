import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/assistance_profile_screen/views/screens/assistance_header.dart';
import 'package:nas_iii/app/modules/hirer/review_rating/controllers/review_rating_controller.dart';
import 'package:nas_iii/app/modules/hirer/review_rating/views/screens/review_card.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/l10n.dart';

class ReviewRatingView extends GetView<ReviewRatingController> {
  const ReviewRatingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        children: [
          AssistanceHeader(
            isDrawer: false,
            greeting: S.of(context).reviewRating,
            height: SizeConfig.getHeight(151),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.getHeight(20),
                vertical: SizeConfig.getWidth(12),
              ),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(SizeConfig.getWidth(20)),
                  topRight: Radius.circular(SizeConfig.getWidth(20)),
                ),
              ),
              child: Column(
                spacing: SizeConfig.getHeight(12),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: SizeConfig.getWidth(12),
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          S.of(context).reviewsRatingsHistory,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColors.onSurface,
                            fontSize: SizeConfig.getTextSize(16),
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Get.toNamed(Routes.ADD_REVIEW, arguments: controller.jobId.value)?.then((
                            _,
                          ) {
                            controller.loadReviewedJobs();
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          elevation: 0,
                          shadowColor: Colors.transparent,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient: AppColors.greenGradient,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                            child: Text(
                              S.of(context).addReview,
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontSize: SizeConfig.responsiveTextSize(15),
                                color: AppColors.onPrimary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: Obx(() {
                      if (controller.reviews.isEmpty) {
                        return Center(
                          child: Text(
                            S.of(context).noreviewsavailable,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        );
                      }
                      return ListView.builder(
                        padding: EdgeInsets.symmetric(vertical: SizeConfig.getHeight(8)),
                        itemCount: controller.reviews.length,
                        itemBuilder: (context, index) {
                          final review = controller.reviews[index];
                          return ReviewCard(review: review);
                        },
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/add_review_screen/controllers/add_review_controller.dart';
import 'package:nas_iii/app/modules/hirer/add_review_screen/views/widget/add_review_card.dart';
import 'package:nas_iii/app/modules/hirer/assistance_profile_screen/views/screens/assistance_header.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';
import 'package:nas_iii/presentation/widgets/ratting_card.dart';

class AddReviewView extends GetView<AddReviewController> {
  const AddReviewView({super.key});

  @override
  Widget build(BuildContext context) {
    controller.keyboardHeight.value = MediaQuery.of(context).viewInsets.bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.white,
        systemNavigationBarDividerColor: Colors.white,
        systemNavigationBarContrastEnforced: false,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: AppColors.primary,
        body: Column(
          children: [
            AssistanceHeader(
              isDrawer: false,
              greeting: S.of(context).addReview,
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
                  color: AppColors.surface,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(SizeConfig.getWidth(20)),
                    topRight: Radius.circular(SizeConfig.getWidth(20)),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Obx(() {
                  if (controller.unreviewedJobs.isEmpty) {
                    return Center(
                      child: Text(
                        S.of(context).nojobstoreview,
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(color: AppColors.onSurface),
                      ),
                    );
                  }
                  return Form(
                    key: controller.reviewForm,
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: EdgeInsets.only(bottom: controller.keyboardHeight.value ?? 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: SizeConfig.screenWidth > 800
                                ? SizeConfig.getHeight(400)
                                : SizeConfig.getHeight(345),
                            child: PageView.builder(
                              controller: controller.pageController = PageController(
                                viewportFraction: 0.92,
                              ),
                              padEnds: false,
                              itemCount: controller.unreviewedJobs.length,
                              onPageChanged: (index) {
                                controller.updateSelectedJob(index);
                              },
                              itemBuilder: (context, index) {
                                final job = controller.unreviewedJobs[index];
                                return AnimatedBuilder(
                                  animation: controller.pageController,
                                  builder: (context, child) {
                                    if (!controller.pageController.hasClients) return child!;
                                    double scale = 1.0;
                                    final page = controller.pageController.page ?? 0.0;
                                    scale = (1 - (page - index).abs() * 0.1).clamp(0.9, 1.0);

                                    return Transform.scale(scale: scale, child: child);
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(4)),
                                    child: GestureDetector(
                                      onTap: () {
                                        controller.pageController.animateToPage(
                                          index,
                                          duration: const Duration(milliseconds: 300),
                                          curve: Curves.easeInOut,
                                        );
                                      },
                                      child: ReviewCard(
                                        reviewJob: job,
                                        onViewProfile: () {
                                          Get.toNamed(
                                            Routes.JOB_REVIEW_SCREEN,
                                            arguments: {
                                              'id': job.isHirer
                                                  ? job.selectedAssistant?.id ?? '_'
                                                  : job.hirer?.id,
                                              'shouldFetchApi': true,
                                            },
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),

                          SizedBox(height: SizeConfig.getHeight(24)),

                          Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  S.of(context).ratings,
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontSize: SizeConfig.responsiveTextSize(18),
                                  ),
                                ),
                                SizedBox(height: SizeConfig.getHeight(8)),

                                Obx(
                                  () => StarRatingCard(
                                    size: SizeConfig.getHeight(32),
                                    rating: controller.selectedRating.value.toDouble(),
                                    selectable: true,
                                    onRatingSelected: (rating) {
                                      controller.setRating(rating.toDouble());
                                    },
                                  ),
                                ),

                                SizedBox(height: SizeConfig.getHeight(8)),
                                Text(
                                  S.of(context).rateYourExperience,
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppColors.onSurface,
                                    fontSize: SizeConfig.responsiveTextSize(12),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: SizeConfig.getHeight(24)),

                          /// 💬 Review Input
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                S.of(context).review,
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: AppColors.onSurface,
                                  fontSize: SizeConfig.responsiveTextSize(18),
                                ),
                              ),
                              SizedBox(height: SizeConfig.getHeight(8)),
                              SizedBox(
                                height: SizeConfig.getHeight(166),
                                child: Card(
                                  elevation: 2,
                                  shadowColor: AppColors.lightGrey,
                                  child: Builder(
                                    builder: (fieldContext) {
                                      return TextFormField(
                                        focusNode: controller.reviewTextFocus,
                                        controller: controller.reviewController,
                                        maxLines: 5,
                                        onTap: () {
                                          Future.delayed(const Duration(milliseconds: 500), () {
                                            final RenderObject? object = fieldContext
                                                .findRenderObject();
                                            if (object is RenderBox) {
                                              final position = object.localToGlobal(Offset.zero);
                                              final screenHeight = MediaQuery.of(context).size.height;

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
                                        validator: (value) {
                                          if (value == null || value.trim().isEmpty) {
                                            return S.of(context).pleaseEnterYourReview;
                                          }
                                          return null;
                                        },
                                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                          color: AppColors.darkGrey,
                                          fontSize: SizeConfig.getTextSize(14),
                                        ),
                                        decoration: InputDecoration(
                                          hintText: S.of(context).typeHere,
                                          hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                            color: AppColors.darkGrey.withOpacity(0.6),
                                            fontSize: SizeConfig.getTextSize(14),
                                          ),
                                          contentPadding: EdgeInsets.symmetric(
                                            horizontal: SizeConfig.getWidth(12),
                                            vertical: SizeConfig.getHeight(12),
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              SizeConfig.getHeight(20),
                                            ),
                                            borderSide: BorderSide(color: Colors.transparent),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              SizeConfig.getHeight(20),
                                            ),
                                            borderSide: BorderSide(color: Colors.transparent),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              SizeConfig.getHeight(20),
                                            ),
                                            borderSide: BorderSide(
                                              color: Colors.transparent,
                                              width: 2,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              SizedBox(height: SizeConfig.getHeight(24)),
                            ],
                          ),

                          /// 💾 Save Button
                          CustomButton(
                            text: S.of(context).save,
                            onPressed: () {
                              controller.submitReview();
                            },
                          ),
                          SizedBox(height: SizeConfig.getHeight(24)),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

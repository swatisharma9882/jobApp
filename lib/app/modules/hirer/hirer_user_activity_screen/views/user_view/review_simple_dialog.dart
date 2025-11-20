import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/hirer_user_activity_screen/controllers/user_acitvity_controller.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/core/utils/validations_file.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';
import 'package:nas_iii/presentation/widgets/ratting_card.dart';

class ReviewSimpleDialog extends GetView<UserActivityController> {
  const ReviewSimpleDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController reviewController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    return Form(
      key: formKey,
      child: Padding(
        padding: EdgeInsets.only(top: SizeConfig.getHeight(30)),
        child: Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
          width: SizeConfig.getWidth(347),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: SizeConfig.getHeight(18),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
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
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(12)),
                        child: GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          onTap: (){
                            Get.back();
                            controller.getActivityData();

                          },
                          child: Align(
                            alignment: AlignmentGeometry.centerRight,
                            child: Icon(Icons.close),
                          ),
                        ),
                      ),
                      Text(
                        S.of(context).congrats,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.selectAssistanceDescriptionColor,
                          fontSize: SizeConfig.responsiveTextSize(20),
                        ),
                      ),
                      SizedBox(height: SizeConfig.getHeight(5)),
                      Text(
                        S.of(context).jobCompleted,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.selectAssistanceDescriptionColor,
                          fontSize: SizeConfig.responsiveTextSize(16),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(22)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          S.of(context).assignedTo,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.nameColor,
                            fontSize: SizeConfig.responsiveTextSize(15),
                          ),
                        ),
                        StarRatingCard(
                          size: SizeConfig.getHeight(20),
                          rating: controller.markCompletedResponse.value?.hirer?.rating ?? 0,
                          selectable: false,
                        ),
                      ],
                    ),
                    SizedBox(height: SizeConfig.getHeight(6)),
                    Text(
                      controller.markCompletedResponse.value?.hirer?.name ?? '',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.onSurface,
                        fontSize: SizeConfig.responsiveTextSize(18),
                      ),
                    ),
                    SizedBox(height: SizeConfig.getHeight(8)),
                    Divider(
                      height: SizeConfig.getHeight(24),
                      color: AppColors.divider,
                      thickness: SizeConfig.getHeight(2),
                    ),

                    SingleChildScrollView(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            S.of(context).ratings,
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontSize: SizeConfig.responsiveTextSize(16),
                            ),
                          ),
                          SizedBox(width: 4),
                          Obx(
                            () => StarRatingCard(
                              size: SizeConfig.getHeight(32),
                              rating: controller.selectedRating.value.toDouble(),
                              selectable: true,
                              onRatingSelected: (rating) {
                                controller.setRating(rating);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),

                    Text(
                      S.of(context).rateYourExperience,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.darkGrey,
                        fontSize: SizeConfig.responsiveTextSize(15),
                      ),
                    ),

                    SizedBox(height: SizeConfig.getHeight(22)),
                    Text(
                      S.of(context).review,
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(fontSize: SizeConfig.responsiveTextSize(16)),
                    ),
                    SizedBox(height: SizeConfig.getHeight(12)),
                    SizedBox(
                      height: SizeConfig.getHeight(123),
                      child: Card(
                        elevation: 2,
                        shadowColor: AppColors.lightGrey,
                        child: TextFormField(
                          focusNode: controller.reviewFocusNode,
                          controller: reviewController,
                          maxLines: 5,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.darkGrey,
                            fontSize: SizeConfig.getTextSize(14),
                          ),
                          validator: (value) => AppValidator.validateNotEmpty(value),
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            hintText: S.current.typeHere,
                            hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.darkGrey.withOpacity(0.6),
                              fontSize: SizeConfig.getTextSize(14),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: SizeConfig.getWidth(12),
                              vertical: SizeConfig.getHeight(12),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(SizeConfig.getHeight(20)),
                              borderSide: BorderSide(color: Colors.transparent, width: 1),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(SizeConfig.getHeight(20)),
                              borderSide: BorderSide(color: Colors.transparent, width: 1),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(SizeConfig.getHeight(20)),
                              borderSide: BorderSide(color: Colors.transparent, width: 1),
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: SizeConfig.getHeight(22)),

                    SizedBox(
                      width: double.infinity,
                      child: CustomButton(
                        text: S.of(context).save,
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            controller.reviewFocusNode.unfocus();
                            Get.back();
                            controller.submitReview(reviewController.text.trim());
                          }
                        },
                        backgroundColor: AppColors.lightGreenColor,
                        borderRadius: 30,
                        height: 56,
                        textStyle: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: SizeConfig.getHeight(18)),
            ],
          ),
        ),
      ),
    );
  }
}

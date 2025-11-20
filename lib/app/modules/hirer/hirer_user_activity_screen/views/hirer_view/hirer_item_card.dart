import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/model/response_model/activity_hirer_response.dart';
import 'package:nas_iii/data/model/response_model/applied_assistance_list_response.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_image_view.dart';
import 'package:nas_iii/presentation/widgets/ratting_card.dart';

import '../../../../../../gen/assets.gen.dart';
import '../../../../../../generated/assets.dart' as Assests;

class HirerItemCard extends StatelessWidget {
  final PastAssistent? pastAssistent;
  final Function(AcceptedUsers data)? onReviewProfile;

  const HirerItemCard(this.pastAssistent, this.onReviewProfile, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: SizeConfig.getHeight(355),
      margin: EdgeInsets.only(bottom: SizeConfig.getHeight(24)),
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
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              spacing: SizeConfig.getHeight(8),
              children: [
                SizedBox(height: SizeConfig.getHeight(50)),
                Text(
                  pastAssistent?.selectedAssistant?.name ?? '',
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(fontSize: SizeConfig.responsiveTextSize(18)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                StarRatingCard(
                  rating: pastAssistent?.userReview?.rating?.toDouble() ?? 0,
                  size: SizeConfig.getHeight(24),
                ),
                Row(
                  spacing: SizeConfig.getWidth(4),
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      Assets.svgs.expertiesIcon,
                      width: SizeConfig.getWidth(22),
                      height: SizeConfig.getHeight(22),
                    ),
                    Flexible(
                      child: Text(
                        pastAssistent?.selectedAssistant?.name  ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.darkGrey,
                          fontSize: SizeConfig.responsiveTextSize(14),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: SizeConfig.getWidth(4),
                  children: [
                    Image.asset(
                      Assests.Assets.imagesLocationIcon,
                      scale: 5,
                      color: AppColors.iconColor,
                    ),
                    Text(
                      pastAssistent?.formattedDistance??'',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.darkGrey,
                        fontSize: SizeConfig.responsiveTextSize(14),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                Visibility(
                  visible: pastAssistent?.userReview==null,
                  child: Flexible(
                    child: OutlinedButton(
                      onPressed: () {
                        Get.toNamed(Routes.ADD_REVIEW,arguments: {'jobId': pastAssistent?.sId},);

                      },
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: AppColors.lightGrey, width: 1),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(55)),
                      ),
                      child: Text(
                        S.of(context).review,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: SizeConfig.responsiveTextSize(15),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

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

          Positioned(
            top: SizeConfig.getHeight(12),
            left: 0,
            right: 0,
            child: Align(
              alignment: Alignment.topCenter,
              child: CustomCachedImage(
                imageUrl: pastAssistent?.selectedAssistant?.profilePhoto,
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

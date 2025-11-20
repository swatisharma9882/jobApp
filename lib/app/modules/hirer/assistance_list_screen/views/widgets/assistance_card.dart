import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/model/response_model/applied_assistance_list_response.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_image_view.dart';
import 'package:nas_iii/presentation/widgets/ratting_card.dart';

import '../../../../../../gen/assets.gen.dart';
import '../../../../../../generated/assets.dart' as Assests;

class AssistantCard extends StatelessWidget {
  final AcceptedUsers acceptedUsers;
  final AppliedAssistance? appliedAssistanceData;
  final Function(AcceptedUsers data)? onViewProfile;
  final Function(AcceptedUsers data)? onSelectAssistant;

  const AssistantCard({
    super.key,
    required this.acceptedUsers,
    required this.onSelectAssistant,
    required this.onViewProfile,
    required this.appliedAssistanceData,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
              spacing: SizeConfig.getHeight(8),
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: SizeConfig.getHeight(60)),
                Text(
                  acceptedUsers.name ?? '',
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(fontSize: SizeConfig.responsiveTextSize(18)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                StarRatingCard(
                  rating: acceptedUsers.rating?.toDouble() ?? 0,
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
                    SizedBox(width: SizeConfig.getWidth(4)),
                    Flexible(
                      child: Text(
                        appliedAssistanceData?.description ?? '',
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
                  spacing: SizeConfig.getWidth(4),
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      Assests.Assets.imagesLocationIcon,
                      scale: 5,
                      color: AppColors.iconColor,
                    ),
                    SizedBox(width: 4),
                    Text(
                      acceptedUsers.formattedDistance,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.darkGrey,
                        fontSize: SizeConfig.responsiveTextSize(14),
                      ),
                    ),
                  ],
                ),

                Row(
                  spacing: SizeConfig.getWidth(8),
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          if (onViewProfile != null && acceptedUsers.sId != null) {
                            onViewProfile!(acceptedUsers);
                          }
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.black, width: 1.5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(SizeConfig.getWidth(22)),
                          ),
                          padding: EdgeInsets.symmetric(vertical: SizeConfig.getHeight(12)),
                        ),
                        child: Text(
                          S.of(context).viewProfile,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: SizeConfig.responsiveTextSize(15),
                          ),
                        ),
                      ),
                    ),

                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          if (onSelectAssistant != null && acceptedUsers.sId != null) {
                            onSelectAssistant!(acceptedUsers);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.darkGreen,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(SizeConfig.getWidth(22)),
                          ),
                          padding: EdgeInsets.symmetric(vertical: SizeConfig.getHeight(8)),
                        ),
                        child: Text(
                          S.of(context).selectAssistant,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontSize: SizeConfig.responsiveTextSize(15),
                          ),
                        ),
                      ),
                    ),
                  ],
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
            top: SizeConfig.getHeight(20),
            left: 0,
            right: 0,
            child: Align(
              alignment: Alignment.topCenter,
              child: CustomCachedImage(
                imageUrl: acceptedUsers.profilePhoto,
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

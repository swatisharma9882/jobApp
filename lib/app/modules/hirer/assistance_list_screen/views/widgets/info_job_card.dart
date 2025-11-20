import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/assistance_list_screen/controllers/assistance_list_screen_controller.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/model/response_model/applied_assistance_list_response.dart';
import 'package:nas_iii/generated/assets.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';
import 'package:nas_iii/presentation/widgets/common_image_view.dart';
import 'package:nas_iii/presentation/widgets/ratting_card.dart';

class InfoJobCard extends GetView<AssistanceListScreenController> {
  final AcceptedUsers acceptedUser;
  final String jobName;

  const InfoJobCard({super.key, required this.acceptedUser, required this.jobName});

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

        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: SizeConfig.getWidth(4),
            children: [
              Flexible(
                child: Text(
                  jobName,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontSize: SizeConfig.responsiveTextSize(22),
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                ),
              ),

              Stack(
                children: [
                  Image.asset(Assets.imagesBlueLocationIcon, height: iconHeight, width: iconWidth),
                  Positioned(
                    top: (iconHeight - imageSize) / 4.2,
                    left: (iconWidth - imageSize) / 2,
                    child: CustomCachedImage(
                      imageUrl: acceptedUser.profilePhoto,
                      isCircle: true,
                      width: imageSize,
                      height: imageSize,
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
                  acceptedUser.name ?? '',
                  style: theme.textTheme.titleMedium,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              SizedBox(width: SizeConfig.getWidth(18)),
              StarRatingCard(
                rating: acceptedUser.rating?.toDouble() ?? 0,
                size: SizeConfig.getHeight(28),
              ),
              SizedBox(width: SizeConfig.getWidth(18)),
            ],
          ),

          SizedBox(height: SizeConfig.getHeight(32)),

          Flexible(
            child: CustomButton(
              text: S.of(context).viewProfile,
              onPressed: () async {
                Get.back();
                await controller.onViewProfile(acceptedUser);
              },
            ),
          ),
        ],
      ),
    );
  }
}

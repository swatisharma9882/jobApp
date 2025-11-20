import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/model/response_model/activity_hirer_response.dart';
import 'package:nas_iii/presentation/widgets/common_image_view.dart';
import 'package:nas_iii/generated/assets.dart' as Icon;
import '../../../../../../gen/assets.gen.dart';

class ActiveAssistanceItemCard extends StatelessWidget {
  final ActiveAssistent? activeAssistent;
  final Function(PastAssistent data)? onTap;

  const ActiveAssistanceItemCard(this.activeAssistent, this.onTap, {super.key});

  @override
  Widget build(BuildContext context) {
    final assistant = activeAssistent?.selectedAssistant;

    return Container(
      margin: EdgeInsets.only(bottom: SizeConfig.getHeight(8)),
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.getWidth(16),
        vertical: SizeConfig.getHeight(12),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.background,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: SizeConfig.getWidth(12),
        children: [
          CustomCachedImage(
            imageUrl: assistant?.profilePhoto,
            isCircle: true,
            width: SizeConfig.getWidth(60),
            height: SizeConfig.getWidth(60),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: SizeConfig.getHeight(6),
              children: [
                Text(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,

                  assistant?.name ?? '',
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(fontSize: SizeConfig.responsiveTextSize(15)),
                ),

                Row(
                  spacing: SizeConfig.getWidth(6),
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      Assets.svgs.expertiesIcon,
                      width: SizeConfig.getWidth(18),
                      height: SizeConfig.getWidth(18),
                      colorFilter: const ColorFilter.mode(Colors.black54, BlendMode.srcIn),
                    ),

                    Flexible(
                      child: Text(
                        activeAssistent?.description ?? '_',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.darkGrey,
                          fontSize: SizeConfig.responsiveTextSize(14),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: SizeConfig.getHeight(8)),

                Row(
                  spacing: SizeConfig.getWidth(8),
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.getWidth(16),
                        vertical: SizeConfig.getHeight(6),
                      ),
                      decoration: BoxDecoration(
                        color: activeAssistent?.status?.backgroundColor,
                        borderRadius: BorderRadius.circular(32),
                      ),
                      child: Text(
                        activeAssistent?.status?.label ?? '',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.white,
                          fontSize: SizeConfig.responsiveTextSize(15),
                        ),
                      ),
                    ),

                    Container(
                      height: SizeConfig.getHeight(35),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(32),
                        color: AppColors.primary,
                      ),
                      child: IconButton(
                        onPressed: () {
                          Get.toNamed(
                            Routes.USER_CHAT_DETAILS_SCREEN,
                            arguments: {
                              'id': activeAssistent?.sId,
                              'name': assistant?.name,
                              'profileImage': assistant?.profilePhoto,
                            },
                          );
                        },
                        icon: SvgPicture.asset(Icon.Assets.svgsMessageIcon),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/data/model/response_model/activity_user_response.dart';
import 'package:nas_iii/domain/entities/enum/activity_status.dart';
import 'package:nas_iii/gen/assets.gen.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';
import 'package:nas_iii/presentation/widgets/common_image_view.dart';
import 'package:nas_iii/presentation/widgets/vertical_dotted_divider.dart';

class UserActiveAssistanceItemCard extends StatelessWidget {
  final InProgress? activeAssistent;
  final Function(InProgress data)? onTap;
  final Function(InProgress data)? onCancel;

  const UserActiveAssistanceItemCard(this.activeAssistent, this.onTap, this.onCancel, {super.key});

  @override
  Widget build(BuildContext context) {
    final assistant = activeAssistent;
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: SizeConfig.getHeight(16)),
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.getWidth(16),
        vertical: SizeConfig.getHeight(12),
      ),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      child: Stack(
        children: [
          Positioned(
            left: SizeConfig.getWidth(30),
            top: SizeConfig.getHeight(62),
            child: VerticalDottedLine(
              height: SizeConfig.responsiveTextSize(70),
              color: Colors.grey,
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: SizeConfig.getHeight(18),
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: SizeConfig.getWidth(12),
                children: [
                  CustomCachedImage(
                    imageUrl: assistant?.image,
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
                          assistant?.title ?? '',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: SizeConfig.responsiveTextSize(15),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              Assets.svgs.expertiesIcon,
                              width: SizeConfig.getWidth(18),
                              height: SizeConfig.getWidth(18),
                              colorFilter: const ColorFilter.mode(Colors.black54, BlendMode.srcIn),
                            ),
                            SizedBox(width: SizeConfig.getWidth(6)),
                            Flexible(
                              child: Text(
                                activeAssistent?.description ?? '_',
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: AppColors.darkGrey,
                                  fontSize: SizeConfig.responsiveTextSize(14),
                                ),
                              ),
                            ),
                          ],
                        ),

                        if (activeAssistent?.status == ActivityStatusEnum.inProgress)
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: SizeConfig.getWidth(16),
                              vertical: SizeConfig.getHeight(6),
                            ),
                            decoration: BoxDecoration(
                              color: activeAssistent?.status.backgroundColor,
                              borderRadius: BorderRadius.circular(32),
                            ),
                            child: Text(
                              S.of(context).jobAssigned,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppColors.white,
                                fontSize: SizeConfig.responsiveTextSize(15),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: SizeConfig.getWidth(12),
                children: [
                  Container(
                    color: Colors.white,
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: SizeConfig.getHeight(4)),
                      height: SizeConfig.getHeight(60),
                      width: SizeConfig.getWidth(60),
                      decoration: BoxDecoration(
                        color: AppColors.ultraLightGrey.withAlpha(87),
                        borderRadius: BorderRadius.circular(80),
                      ),
                      child: Image.asset(
                        Assets.images.acitivtyFlag.path,
                        scale: 3,
                        color: AppColors.onBackground,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      spacing: SizeConfig.getHeight(6),
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: SizeConfig.getHeight(1)),
                        Text(
                          S.of(context).youHaveReachedAtTheMarkedLocation,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.darkGrey,
                            fontSize: SizeConfig.responsiveTextSize(14),
                          ),
                          maxLines: 2,
                        ),
                        if (activeAssistent?.status == ActivityStatusEnum.inProgress)
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: SizeConfig.getWidth(16),
                              vertical: SizeConfig.getHeight(6),
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.pendingStatusColor,
                              borderRadius: BorderRadius.circular(32),
                            ),
                            child: Text(
                              activeAssistent?.status.label ?? '',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppColors.white,
                                fontSize: SizeConfig.responsiveTextSize(15),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.getWidth(12),
                    vertical: SizeConfig.getWidth(12),
                  ),
                  child: Row(
                    spacing: SizeConfig.getWidth(12),
                    children: [
                      Expanded(
                        child: CustomButton(
                          height: SizeConfig.getHeight(60),
                          onPressed: () => onTap?.call(activeAssistent!),
                          text: S.of(context).markComplete,
                        ),
                      ),
                      SizedBox(
                        height: SizeConfig.getHeight(56),
                        child: OutlinedButton(
                          onPressed: () => onCancel?.call(activeAssistent!),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: AppColors.primary, width: 1.5),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                            padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(24)),
                            foregroundColor: AppColors.primary,
                          ),
                          child: Text(
                            S.current.cancel,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppColors.primary,
                              fontSize: SizeConfig.responsiveTextSize(16),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

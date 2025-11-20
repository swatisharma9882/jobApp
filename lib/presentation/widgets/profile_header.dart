import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/gen/assets.gen.dart';
import 'package:nas_iii/presentation/widgets/common_image_view.dart';

class ProfileHeader extends StatelessWidget {
  final Rx<String>? userProfile;
  final Rx<String>? customerName;
  final String? lable;

  final bool showDrawerIcon;
  final VoidCallback? onDrawerTap;

  final bool showExtraIcon;
  final VoidCallback? onExtraIconTap;
  final String? extraIconAsset;

  final String? description;

  final bool isBottomRowVisible;
  final bool isProfilePicture;

  final Widget? leftBottomRow;
  final Widget? rightBottomRow;

  final double? height;
  final bool? isLeftCenterText;
  final Widget? isLeftCenter;

  final Rx<int>? notificationCount;

  const ProfileHeader({
    super.key,
    required this.userProfile,
    this.customerName,
    this.showDrawerIcon = true,
    this.onDrawerTap,
    this.showExtraIcon = false,
    this.extraIconAsset,
    this.onExtraIconTap,
    this.isBottomRowVisible = false,
    this.isLeftCenterText = false,
    this.isProfilePicture = true,
    this.isLeftCenter,
    this.leftBottomRow,
    this.rightBottomRow,
    this.description,
    this.lable,
    this.height,
    this.notificationCount,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Stack(
      children: [
        Positioned(
          top: SizeConfig.responsiveTextSize(52, smallSize: 47),
          left: isRtl ? SizeConfig.responsiveTextSizeDiff(32) : SizeConfig.getWidth(12),
          right: isRtl
              ? isLeftCenterText == true
                    ? SizeConfig.getWidth(12)
                    : null
              : SizeConfig.responsiveTextSizeDiff(32),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (!isRtl && isLeftCenterText == true) Flexible(child: isLeftCenter ?? SizedBox()),

              if (!isRtl && isLeftCenterText == false) SizedBox(),

              if (isRtl && isLeftCenterText == true) isLeftCenter ?? SizedBox(),

              Row(
                mainAxisAlignment: isRtl ? MainAxisAlignment.start : MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (isRtl && showDrawerIcon)
                    GestureDetector(
                      onTap: onDrawerTap,
                      child: SvgPicture.asset(
                        Assets.svgs.drawerIcon,
                        width: SizeConfig.getWidth(56),
                        height: SizeConfig.getHeight(56),
                      ),
                    ),
                  if (isRtl && showExtraIcon && extraIconAsset != null)
                    SizedBox(width: SizeConfig.getWidth(12)),

                  if (showExtraIcon && extraIconAsset != null)
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          onTap: onExtraIconTap,
                          child: SvgPicture.asset(
                            extraIconAsset!,
                            color: Colors.white,
                            width: SizeConfig.getWidth(32),
                            height: SizeConfig.getHeight(32),
                          ),
                        ),

                        Visibility(
                          visible: (notificationCount?.value ?? 0) > 0,
                          child: Obx(() {
                            return Positioned(
                              right: -4,
                              top: -4,
                              child: Container(
                                padding: EdgeInsets.all(6),
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  notificationCount?.value.toString() ?? '',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),

                  if (!isRtl && showExtraIcon) SizedBox(width: SizeConfig.getWidth(12)),

                  if (!isRtl && showDrawerIcon)
                    GestureDetector(
                      onTap: onDrawerTap,
                      child: SvgPicture.asset(
                        Assets.svgs.drawerIcon,
                        width: SizeConfig.getWidth(56),
                        height: SizeConfig.getHeight(56),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(
          height: height ?? SizeConfig.getHeight(281),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  left: SizeConfig.getWidth(40),
                  right: SizeConfig.getWidth(40),
                  // bottom: SizeConfig.getHeight(71),
                  // top: SizeConfig.getHeight(79),
                ),
                child: Obx(() {
                  userProfile?.value;
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (isProfilePicture)
                        CustomCachedImage(
                          imageUrl: userProfile?.value,
                          isCircle: true,
                          width: SizeConfig.getHeight(114),
                          height: SizeConfig.getHeight(114),
                        ),
                      if (isProfilePicture) SizedBox(width: SizeConfig.getWidth(16)),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              lable ?? '',
                              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                                color: Colors.white,
                                fontSize: SizeConfig.responsiveTextSize(20),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            // SizedBox(width: SizeConfig.getWidth(12),),
                            FittedBox(
                              child: Text(
                                customerName?.value ?? '',
                                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                                  color: Colors.white,
                                  fontSize: SizeConfig.responsiveTextSize(20),
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (description?.isNotEmpty == true)
                              FittedBox(
                                child: Text(
                                  description ?? '',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Colors.white.withValues(alpha: 0.82),
                                    fontSize: SizeConfig.responsiveTextSize(16),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ],
          ),
        ),
        if (isBottomRowVisible)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: SizeConfig.getWidth(40)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  leftBottomRow ?? SizedBox(),
                  SizedBox(width: SizeConfig.getWidth(16)),
                  rightBottomRow ?? SizedBox(),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

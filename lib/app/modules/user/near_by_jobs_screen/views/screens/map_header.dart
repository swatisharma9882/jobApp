import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/gen/assets.gen.dart';

class MapHeader extends StatelessWidget {
  final bool showDrawerIcon;
  final VoidCallback? onDrawerTap;

  final bool showExtraIcon;
  final String? extraIconAsset;
  final String? lable;
  final String? description;
  final VoidCallback? onExtraIconTap;
  final Rx<int>? notificationCount;
  final bool isBottomRowVisible;

  final Widget? leftBottomRow;
  final Widget? rightBottomRow;

  const MapHeader({
    super.key,
    this.showDrawerIcon = true,
    this.onDrawerTap,
    this.showExtraIcon = false,
    this.extraIconAsset,
    this.onExtraIconTap,
    this.description,
    this.lable,
    this.isBottomRowVisible = false,
    this.leftBottomRow,
    this.rightBottomRow,
    this.notificationCount,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Stack(
      children: [
        Positioned(
          top: SizeConfig.responsiveTextSize(52, smallSize: 47),
          left: isRtl ? SizeConfig.responsiveTextSizeDiff(32) : null,
          right: isRtl ? null : SizeConfig.responsiveTextSizeDiff(32),
          child: Row(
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
                      onTap: onExtraIconTap,
                      child: SvgPicture.asset(
                        extraIconAsset!,
                        width: SizeConfig.getWidth(32),
                        height: SizeConfig.getHeight(32),
                        color: Colors.white,
                      ),
                    ),
                    if (notificationCount?.value != 0)
                      Obx(() {
                        return Positioned(
                          right: -4,
                          top: -4,
                          child: Container(
                            padding: EdgeInsets.all(6),
                            decoration: const BoxDecoration(
                              color: Colors.black,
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
        ),
        Positioned(
          top: SizeConfig.responsiveTextSize(52, smallSize: 47),
          left: isRtl ? null : SizeConfig.responsiveTextSizeDiff(32),
          right: isRtl ? SizeConfig.responsiveTextSizeDiff(32) : null,
          child: Row(
            mainAxisAlignment: isRtl ? MainAxisAlignment.start : MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: SizeConfig.getWidth(224),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      description ?? '',
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color: Colors.white,
                        fontSize: SizeConfig.getTextSize(20),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '$lable!',
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color: Colors.white,
                        fontSize: SizeConfig.getTextSize(20),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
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

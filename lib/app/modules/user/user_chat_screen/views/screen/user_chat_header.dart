import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/gen/assets.gen.dart';

class UserChatHeader extends StatelessWidget {
  final String greeting;
  final VoidCallback? onBackTap;
  final VoidCallback? onDrawerTap;
  final TextStyle? textStyle;
  final bool? isDrawer;
  final bool? isActionButton;
  final Widget? titleWidget;
  final Widget? actionWidget;
  final double? height;

  const UserChatHeader({
    super.key,
    this.greeting = "John Carter",
    this.onBackTap,
    this.isDrawer = false,
    this.onDrawerTap,
    this.height,
    this.titleWidget,
    this.isActionButton = false,
    this.actionWidget,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Container(
      height: height ?? SizeConfig.getHeight(281),
      width: double.infinity,
      color: AppColors.primary,
      padding: EdgeInsets.only(
        left: SizeConfig.screenWidth > 800 ? SizeConfig.getWidth(10) : SizeConfig.getWidth(22),
        right: SizeConfig.screenWidth > 800 ? SizeConfig.getWidth(10) : SizeConfig.getWidth(22),
        top: MediaQuery.of(context).padding.top + SizeConfig.getHeight(10),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: GestureDetector(
          onTap: onBackTap ?? () => Get.back(),
          child: Container(
            width: SizeConfig.screenWidth > 800
                ? SizeConfig.getWidth(22)
                : SizeConfig.getHeight(48),
            height: SizeConfig.getHeight(48),
            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            child: Center(
              child: Transform(
                alignment: Alignment.center,
                transform: isRtl ? Matrix4.rotationY(math.pi) : Matrix4.identity(),
                child: SvgPicture.asset(
                  Assets.svgs.backIcon,
                  width: SizeConfig.getWidth(16),
                  height: SizeConfig.getHeight(16),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ),
        title: titleWidget,
        trailing: isDrawer == true
            ? GestureDetector(
                onTap: onDrawerTap,
                child: SvgPicture.asset(
                  Assets.svgs.drawerIcon,
                  width: SizeConfig.getWidth(56),
                  height: SizeConfig.getHeight(56),
                ),
              )
            : (isActionButton == true)
            ? actionWidget ?? const SizedBox(width: 48)
            : const SizedBox(width: 48),
      ),
    );
  }
}

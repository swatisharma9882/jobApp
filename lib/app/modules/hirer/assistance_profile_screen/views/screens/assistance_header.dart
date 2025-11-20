import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/gen/assets.gen.dart';

class AssistanceHeader extends StatelessWidget {
  final String greeting;
  final VoidCallback? onBackTap;
  final VoidCallback? onDrawerTap;
  final TextStyle? textStyle;
  final bool? isDrawer;
  final bool? isActionButton;
  final Widget? actionWidget;
  final double? height;

  const AssistanceHeader({
    super.key,
    this.greeting = "John Carter",
    this.onBackTap,
    this.isDrawer = false,
    this.onDrawerTap,
    this.height,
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
            width: SizeConfig.screenWidth > 800?SizeConfig.getWidth(22):SizeConfig.getHeight(48),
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
        title: Padding(
          padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(12)),
          child: Text(
            greeting,
            style:
                textStyle ??
                Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: Colors.white,
                  fontSize: SizeConfig.responsiveTextSize(20),
                ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ),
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

      /*Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [


          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     // Back button
          //     GestureDetector(
          //       onTap: onBackTap ?? () => Get.back(),
          //       child: Container(
          //         width: SizeConfig.getWidth(48),
          //         height: SizeConfig.getHeight(48),
          //         decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
          //         child: Center(
          //           child: Transform(
          //             alignment: Alignment.center,
          //             transform: isRtl ? Matrix4.rotationY(math.pi) : Matrix4.identity(),
          //             child: SvgPicture.asset(
          //               Assets.svgs.backIcon,
          //               width: SizeConfig.getWidth(16),
          //               height: SizeConfig.getHeight(16),
          //               fit: BoxFit.contain,
          //             ),
          //           ),
          //         ),
          //       ),
          //     ),
          //
          //     // Center greeting text
          //     Expanded(
          //       child: Padding(
          //         padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(12)),
          //         child: Text(
          //           greeting,
          //           style:
          //               textStyle ??
          //               Theme.of(context).textTheme.headlineLarge?.copyWith(
          //                 color: Colors.white,
          //                 fontSize: SizeConfig.getTextSize(20),
          //               ),
          //           maxLines: 1,
          //           overflow: TextOverflow.ellipsis,
          //           textAlign: TextAlign.center,
          //         ),
          //       ),
          //     ),
          //
          //     if (isDrawer == true)
          //       GestureDetector(
          //         onTap: onDrawerTap,
          //         child: SvgPicture.asset(
          //           Assets.svgs.drawerIcon,
          //           width: SizeConfig.getWidth(56),
          //           height: SizeConfig.getHeight(56),
          //         ),
          //       )
          //     else if (isActionButton == true)
          //       actionWidget ?? const SizedBox(width: 48)
          //     else
          //       const SizedBox(width: 48),
          //   ],
          // ),
          //
          // SizedBox(height: SizeConfig.getHeight(12)),
        ],
      ),*/
    );
  }
}

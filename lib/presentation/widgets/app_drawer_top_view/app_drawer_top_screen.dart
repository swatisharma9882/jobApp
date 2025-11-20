import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/gen/assets.gen.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/app_drawer_top_view/app_drawer_top_screen_controller.dart';

class AppDrawerTopScreen extends GetView<AppDrawerTopScreenController> {
  const AppDrawerTopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsetsGeometry.only(
            left: SizeConfig.getWidth(32),
            right: SizeConfig.getWidth(32),
            top: SizeConfig.getHeight(59),
          ),
          // padding: EdgeInsets.symmetric(
          //   horizontal: SizeConfig.getWidth(32),
          //   vertical: SizeConfig.getHeight(59),
          // ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Assets.images.appLogo.image(
                width: SizeConfig.getWidth(110),
                height: SizeConfig.getHeight(60),
                fit: BoxFit.contain,
              ),

              Align(
                alignment: AlignmentDirectional.topEnd,
                child: GestureDetector(
                  onTap: () {
                    controller.closeDrawer();
                  },
                  child: CircleAvatar(
                    radius: SizeConfig.getHeight(28),
                    backgroundColor: Theme.of(context).primaryColor,
                    child: SvgPicture.asset(
                      Assets.svgs.closeIcon,
                      width: SizeConfig.getWidth(25),
                      height: SizeConfig.getHeight(21),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _menuItem(Assets.svgs.homeNav, S.of(context).home, 0, context),
              _menuItem(Assets.svgs.messageNav, S.of(context).messages, 1, context),
              _menuItem(Assets.svgs.activityNav, S.of(context).activities, 2, context),
              _menuItem(Assets.svgs.profileNav, S.of(context).profile, 3, context),
            ],
          ),
        ),
        SizedBox(height: SizeConfig.getHeight(8)),
      ],
    );
  }

  Widget _menuItem(String icon, String label, int index, BuildContext context) {
    return GestureDetector(
      onTap: () => controller.onItemTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            backgroundColor: Theme.of(context).primaryColor,
            radius: SizeConfig.getHeight(32),
            child: SvgPicture.asset(
              icon,
              width: SizeConfig.getWidth(34),
              height: SizeConfig.getHeight(34),
            ),
          ),
          SizedBox(height: SizeConfig.getWidth(4)),
          FittedBox(
            child: Text(
              label,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: SizeConfig.responsiveTextSize(16),
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

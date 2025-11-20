import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/gen/assets.gen.dart';
import 'package:nas_iii/generated/l10n.dart';

enum HeaderTab { login, signup }

class LogoHeaderCard extends StatelessWidget {
  final bool showCenterText;
  final String centerText;
  final Rx<HeaderTab>? selectedTab;
  final Function(HeaderTab)? onTabSelected;

  const LogoHeaderCard({
    super.key,
    this.showCenterText = false,
    this.centerText = '',
    this.selectedTab,
    this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: SizeConfig.getHeight(298),
      child: Card(
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(28),
            bottomRight: Radius.circular(28),
          ),
        ),
        color: AppColors.headerColor,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            SizedBox(height: 32),
            Expanded(
              child: Assets.images.appLogo.image(
                width: SizeConfig.screenWidth > 800
                    ? SizeConfig.getWidth(240)
                    : SizeConfig.getWidth(280),
                height: SizeConfig.screenWidth > 800
                    ? SizeConfig.getWidth(85)
                    : SizeConfig.getHeight(103),
                fit: BoxFit.contain,
              ),
            ),
            if (showCenterText)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Center(
                  child: Text(
                    centerText,
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(fontSize: SizeConfig.responsiveTextSize(20)),
                  ),
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () => onTabSelected?.call(HeaderTab.login),
                        child: Center(
                          child: Text(
                            S.of(context).login,
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontSize: SizeConfig.responsiveTextSize(20),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () => onTabSelected?.call(HeaderTab.signup),
                        child: Center(
                          child: Text(
                            S.of(context).signup,
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontSize: SizeConfig.responsiveTextSize(20),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            // Divider at the card's bottom edge
            if (!showCenterText)
              Obx(() {
                return Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          SizedBox(width: SizeConfig.getWidth(43)),
                          Expanded(
                            child: Container(
                              alignment: Alignment.bottomCenter,
                              height: 3,
                              color: selectedTab?.value == HeaderTab.login
                                  ? AppColors.barColor
                                  : Colors.transparent,
                            ),
                          ),
                          SizedBox(width: SizeConfig.getWidth(43)),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          SizedBox(width: SizeConfig.getWidth(43)),
                          Expanded(
                            child: Container(
                              alignment: Alignment.bottomCenter,
                              height: 3,
                              color: selectedTab?.value == HeaderTab.signup
                                  ? AppColors.barColor
                                  : Colors.transparent,
                            ),
                          ),
                          SizedBox(width: SizeConfig.getWidth(43)),
                        ],
                      ),
                    ),
                  ],
                );
              }),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/hirer_user_activity_screen/views/hirer_view/hirer_activity_screen.dart';
import 'package:nas_iii/app/modules/hirer/hirer_user_activity_screen/views/user_view/user_acitivity_screen.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/assets.dart';
import 'package:nas_iii/generated/l10n.dart';

import '../controllers/hirer_user_activity_screen_controller.dart';
import 'acitivity_header.dart';

class HirerUserActivityScreenView extends GetView<HirerUserActivityScreenController> {
  const HirerUserActivityScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        children: [
          ActivityHeader(
            height: SizeConfig.getHeight(151),
            greeting: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () => controller.openActivitySelector(),
              child: Row(
                spacing: SizeConfig.getWidth(12),
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    S.of(context).activities.toUpperCase(),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                      fontSize: SizeConfig.getTextSize(18),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                  SvgPicture.asset(Assets.svgsActivityDropdown),
                ],
              ),
            ),
            isActionButton: false,
            actionWidget: GestureDetector(
              onTap: () {},
              child: Text(
                S.of(context).clear,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontSize: SizeConfig.getTextSize(16),
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.white,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Expanded(
            child: Container(
              clipBehavior: Clip.hardEdge,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(SizeConfig.getWidth(20)),
                  topRight: Radius.circular(SizeConfig.getWidth(20)),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: PageView(
                physics: NeverScrollableScrollPhysics(),
                controller: controller.pageController,
                onPageChanged: controller.onPageChanged,
                children: const [UserActivityScreen(), HirerActivityScreen()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

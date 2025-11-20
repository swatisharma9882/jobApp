import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/home_screen/views/screen/slide_card.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/app_drawer_top_view/app_drawer_top_screen.dart';
import 'package:nas_iii/presentation/widgets/app_drawer_top_view/app_drawer_top_screen_controller.dart';
import 'package:nas_iii/presentation/widgets/common_top_sheet.dart';
import 'package:nas_iii/presentation/widgets/profile_header.dart';

import '../controllers/home_screen_controller.dart';

class HomeScreenView extends GetView<HomeScreenController> {
  const HomeScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Column(
        children: [
          ProfileHeader(
            userProfile: controller.userProfile,
            customerName: controller.customerName,
            description: S.of(context).whatAreYouUpToToday,
            lable: '${S.of(context).hello}:)',
            showDrawerIcon: true,
            onDrawerTap: () {
              TopSheet.show(
                context: context,
                height: SizeConfig.getHeight(328),
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
                child: GetBuilder<AppDrawerTopScreenController>(
                  init: AppDrawerTopScreenController(),
                  builder: (_) => const AppDrawerTopScreen(),
                ),
              ).then((_) {
                controller.setStatusBarTheme();
              });
            },
          ),

          Expanded(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: SlideCard(
                onSwipeUp: () {
                  Get.toNamed(Routes.NEAR_BY_JOBS_SCREEN)?.then((_) {
                    controller.userLocation();
                  });
                },
                onSwipeDown: () {
                  Get.toNamed(Routes.JOB_POST_SCREEN);
                  // Get.to(() => SetPasswordScreen());

                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

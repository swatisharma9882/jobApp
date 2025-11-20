import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/hirer_user_activity_screen/controllers/hirer_user_activity_screen_controller.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/utils/app_status.dart';

class AppDrawerTopScreenController extends GetxController {
  var selectedIndex = 0.obs;

  Future<void> onItemTap(int index) async {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Theme.of(Get.context!).primaryColor,
        statusBarIconBrightness: Brightness.light,
      ),
    );
    // Close drawer before navigation
    Get.back();

    switch (index) {
      case 0:
        if (selectedIndex.value == 0) {
          Get.offAllNamed(Routes.HOME_SCREEN);
        } else {
          Get.offAllNamed(Routes.HOME_SCREEN);
        }

        break;

      case 1:
        // Replace stack with Messages screen
        Get.toNamed(Routes.USER_CHAT_SCREEN);
        break;

      case 2:
        if (Get.isRegistered<HirerUserActivityScreenController>()) {
          await Get.delete<HirerUserActivityScreenController>();
        }
        Get.offNamedUntil(
          Routes.HIRER_USER_ACTIVITY_SCREEN,
          (route) => route.settings.name == Routes.HOME_SCREEN,
        );
        break;

      case 3:
        Get.toNamed(Routes.PROFILE_SETTINGS);
        break;
    }

    selectedIndex.value = index;
    print(selectedIndex.value);
  }

  void closeDrawer() {
    Get.back();
  }

  @override
  void onReady() {
    AppStatusBar.setStatusBar(color: Colors.white, iconBrightness: Brightness.dark);
    super.onReady();
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/hirer_user_activity_screen/controllers/hirer_activity_controller.dart';
import 'package:nas_iii/app/modules/hirer/hirer_user_activity_screen/controllers/user_acitvity_controller.dart';
import 'package:nas_iii/app/modules/hirer/hirer_user_activity_screen/views/activity_selector.dart';

class HirerUserActivityScreenController extends GetxController {
  final UserActivityController userActivityController = Get.find();
  final HirerActivityController hirerActivityController = Get.find();

  final PageController pageController = PageController();
  RxString currentActivity = 'user'.obs;

  int? _pendingPageIndex; // store pending page jump

  /// Open activity selector bottom sheet
  void openActivitySelector() async {
    HapticFeedback.heavyImpact();

    await ActivitySelector.show(
      selectedActivity: currentActivity.value,
      onSelected: (selected) {
        currentActivity.value = selected;

        // Instead of animating immediately, store it
        final pageIndex = (selected == 'user') ? 0 : 1;
        _pendingPageIndex = pageIndex;

        // Schedule jump safely after the current frame
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _tryJumpToPendingPage();
        });
      },
    );
  }

  void _tryJumpToPendingPage() {
    if (_pendingPageIndex != null && pageController.hasClients) {
      pageController.animateToPage(
        _pendingPageIndex!,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      _pendingPageIndex = null;
    }
  }

  void onPageChanged(int index) {
    currentActivity.value = (index == 0) ? 'user' : 'hirer';
    if (index == 0) {
      userActivityController.getActivityData();
    } else {
      hirerActivityController.getActivityData();
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}

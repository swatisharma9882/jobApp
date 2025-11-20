import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/assistance_profile_screen/views/screens/assistance_profile_widget.dart';
import 'package:nas_iii/core/themes/colors.dart';

import '../controllers/assistance_profile_screen_controller.dart';

class AssistanceProfileScreenView extends GetView<AssistanceProfileScreenController> {
  const AssistanceProfileScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Obx(() {
        return AssistanceProfileWidget(
          acceptedUsers: controller.assistanceUserData.value,
        );
      }),
    );
  }
}

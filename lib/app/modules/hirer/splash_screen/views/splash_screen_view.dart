import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/splash_screen/controllers/splash_screen_controller.dart';
import 'package:video_player/video_player.dart';

class SplashScreenView extends GetView<SplashScreenController> {
  const SplashScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Obx(() => controller.isVideoLoaded.value
            ? AspectRatio(
          aspectRatio: controller.videoController.value.aspectRatio,
          child: VideoPlayer(controller.videoController),
        )
            : const SizedBox.shrink()),
      ),
    );
  }
}

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/di/dependency_injection.dart';
import 'package:nas_iii/core/utils/app_logger.dart';
import 'package:nas_iii/core/utils/local_service.dart';
import 'package:nas_iii/core/utils/notification_service.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/generated/assets.dart';
import 'package:video_player/video_player.dart';

class SplashScreenController extends GetxController {
  late VideoPlayerController videoController;
  final isVideoLoaded = false.obs;
  bool _isInitializationComplete = false;
  bool _isVideoComplete = false;

  @override
  void onInit() {
    super.onInit();
    setFullScreenMode();
    DependencyInjection.initLight();
    _initializeAppInBackground();
    Future.delayed(const Duration(milliseconds: 100), _initVideo);
  }

  @override
  void onReady() {
    Future.delayed(const Duration(seconds: 1), () async {
      RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();

      final msg = initialMessage;
      if (msg != null) {
        AppLogger.instance.w("🔹 Handling pending initial notification...");
        NotificationService().handleMessage(msg);
        initialMessage = null; // clear it
      }
    });
    super.onReady();
  }

  void _initVideo() {
    videoController = VideoPlayerController.asset(Assets.videoSplashVideos)
      ..initialize().then((_) {
        isVideoLoaded.value = true;
        videoController.setVolume(0);
        videoController.play();

        videoController.addListener(() {
          if (videoController.value.position >= videoController.value.duration) {
            _isVideoComplete = true;
            _checkAndNavigate();
          }
        });
      });
  }

  Future<void> _initializeAppInBackground() async {
    try {
      await DependencyInjection.initFull();
      // SystemUiManager().init();
      final localeService = Get.find<LocaleService>();
      localeService.getLocale();

      _isInitializationComplete = true;
      _checkAndNavigate();
    } catch (e) {
      AppLogger.instance.e('Initialization error: $e');
      _isInitializationComplete = true;
      _checkAndNavigate();
    }
  }

  void _checkAndNavigate() {
    if (_isVideoComplete && _isInitializationComplete) {
      _navigateToNextScreen();
    }
  }

  void _navigateToNextScreen() {
    Future.delayed(const Duration(milliseconds: 200), () async {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        await exitFullScreen();
      });
      final isLoggedIn = AppStorage().getLoggedIn();
      if (isLoggedIn == true) {
        Get.offNamed(Routes.HOME_SCREEN);
      } else {
        Get.offNamed(Routes.LOGIN_SCREEN);
      }
    });
  }

  @override
  void onClose() {
    videoController.dispose();
    super.onClose();
  }

  Future<void> setFullScreenMode() async {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  Future<void> exitFullScreen() async {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }
}

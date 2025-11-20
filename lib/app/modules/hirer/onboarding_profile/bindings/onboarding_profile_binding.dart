import 'package:get/get.dart';

import '../controllers/onboarding_profile_controller.dart';

class OnboardingProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OnboardingProfileController>(
      () => OnboardingProfileController(),
    );
  }
}

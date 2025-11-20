import 'package:get/get.dart';

import '../controllers/assistance_profile_screen_controller.dart';

class AssistanceProfileScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AssistanceProfileScreenController>(
      () => AssistanceProfileScreenController(),
    );
  }
}

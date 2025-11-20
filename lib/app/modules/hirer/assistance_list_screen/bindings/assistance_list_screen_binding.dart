import 'package:get/get.dart';

import '../controllers/assistance_list_screen_controller.dart';

class AssistanceListScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AssistanceListScreenController>(
      () => AssistanceListScreenController(),
    );
  }
}

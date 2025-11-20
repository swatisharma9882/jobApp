import 'package:get/get.dart';

import '../controllers/admin_chat_screen_controller.dart';

class AdminChatScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminChatScreenController>(() => AdminChatScreenController());
  }
}

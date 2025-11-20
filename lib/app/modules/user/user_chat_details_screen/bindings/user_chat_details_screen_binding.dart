import 'package:get/get.dart';

import '../controllers/user_chat_details_screen_controller.dart';

class UserChatDetailsScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserChatDetailsScreenController>(
      () => UserChatDetailsScreenController(),
    );
  }
}

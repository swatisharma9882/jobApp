import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/hirer_user_activity_screen/controllers/hirer_activity_controller.dart';
import 'package:nas_iii/app/modules/hirer/hirer_user_activity_screen/controllers/user_acitvity_controller.dart';

import '../controllers/hirer_user_activity_screen_controller.dart';

class HirerUserActivityScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HirerUserActivityScreenController>(
          () => HirerUserActivityScreenController(),
      fenix: true,
    );

    Get.lazyPut<UserActivityController>(() => UserActivityController(), fenix: true);
    Get.lazyPut<HirerActivityController>(() => HirerActivityController(), fenix: true);
  }
}

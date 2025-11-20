import 'package:get/get.dart';
import 'package:nas_iii/core/api/api_client.dart';
import 'package:nas_iii/domain/repositories/notification_repository.dart';
import 'package:nas_iii/domain/repositories_impl/notification_repository_impl.dart';

import '../controllers/notification_screen_controller.dart';

class NotificationScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NotificationScreenController>(() => NotificationScreenController());
    Get.lazyPut<NotificationRepository>(
      () => NotificationRepositoryImpl(client: Get.find<ApiClient>()),
    );
  }
}

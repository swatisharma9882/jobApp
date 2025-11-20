import 'package:get/get.dart';
import 'package:nas_iii/core/api/api_client.dart';
import 'package:nas_iii/domain/repositories/notification_repository.dart';
import 'package:nas_iii/domain/repositories_impl/notification_repository_impl.dart';

import '../controllers/notification_pref_screen_controller.dart';

class NotificationPrefScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NotificationPrefScreenController>(() => NotificationPrefScreenController());
    Get.lazyPut<NotificationRepository>(
      () => NotificationRepositoryImpl(client: Get.find<ApiClient>()),
    );
  }
}

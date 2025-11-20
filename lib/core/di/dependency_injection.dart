import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/map_screen/controller/location_controller.dart';
import 'package:nas_iii/core/api/api_client.dart';
import 'package:nas_iii/core/utils/app_logger.dart';
import 'package:nas_iii/core/utils/notification_service.dart';
import 'package:nas_iii/domain/repositories/activity_hirer_user_repository.dart';
import 'package:nas_iii/domain/repositories/admin_chat_repository.dart';
import 'package:nas_iii/domain/repositories/assistance_repository.dart';
import 'package:nas_iii/domain/repositories/login_repository.dart';
import 'package:nas_iii/domain/repositories/user_chat_repository.dart';
import 'package:nas_iii/domain/repositories_impl/activity_hirer_user_repository_impl.dart';
import 'package:nas_iii/domain/repositories_impl/admin_chat_repository_impl.dart';
import 'package:nas_iii/domain/repositories_impl/assistance_repository_impl.dart';
import 'package:nas_iii/domain/repositories/review_repository.dart';
import 'package:nas_iii/domain/repositories_impl/login_repository_impl.dart';
import 'package:nas_iii/domain/repositories_impl/review_repository_impl.dart';
import 'package:nas_iii/domain/repositories_impl/user_chat_repository_impl.dart';
import 'package:nas_iii/presentation/dialogs/no_internet_connectivity/no_internet_controller.dart';

class DependencyInjection {
  static bool _initialized = false;

  /// Minimal init to make app boot fast
  static Future<void> initLight() async {
    if (_initialized) return;
    _initialized = true;

    ///No internet controller
    Get.put(ConnectivityController(), permanent: true);
  }

  /// Full dependency setup (runs after splash in background)
  static Future<void> initFull() async {
    try {
      ///Firebase init
      await Firebase.initializeApp();
       NotificationService().init();
      ///Global use repo

      Get.lazyPut<ApiClient>(() => ApiClient(), fenix: true);
      Get.lazyPut<LocationController>(() => LocationController(), fenix: true);

      ///Home Screen Repo
      Get.lazyPut<LoginRepository>(
        () => LoginRepositoryImpl(client: Get.find<ApiClient>()),
        fenix: true,
      );

      ///Admin chat repo
      Get.lazyPut<AdminChatRepository>(
        () => AdminChatRepositoryImpl(client: Get.find<ApiClient>()),
        fenix: true,
      );

      ///User chat repo
      Get.lazyPut<UserChatRepository>(
        () => UserChatRepositoryImpl(client: Get.find<ApiClient>()),
        fenix: true,
      );

      ///Activity  repo
      Get.lazyPut<ActivityHirerUserRepository>(
        () => ActivityHirerUserRepositoryImpl(client: Get.find<ApiClient>()),
        fenix: true,
      );

      ///Review rating repo
      Get.lazyPut<ReviewRepository>(
        () => ReviewRepositoryImpl(client: Get.find<ApiClient>()),
        fenix: true,
      );

      ///Assistance  repo
      Get.lazyPut<AssistanceRepository>(
        () => AssistanceRepositoryImpl(client: Get.find<ApiClient>()),
        fenix: true,
      );
    } catch (e) {
      AppLogger.instance.e(' DependencyInjection initFull failed: $e');
    }
  }
}

import 'package:get/get.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/data/model/request_model/notification_manage_request.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';
import 'package:nas_iii/domain/repositories/notification_repository.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

class NotificationPrefScreenController extends GetxController {
  final notificationRepo = Get.find<NotificationRepository>();

  final RxBool adminNotification = true.obs;
  final RxBool offerNotification = true.obs;

  final storage = AppStorage();

  @override
  void onInit() {
    super.onInit();
    adminNotification.value = storage.getAdminNotificationPref() == 1;
    offerNotification.value = storage.getJobNotificationPref() == 1;
  }

  Future<void> savePreferences() async {
    final request = NotificationManageRequest(
      admin: adminNotification.value ? 1 : 0,
      job: offerNotification.value ? 1 : 0,
    );

    final result = await notificationRepo.manageNotificationPref(request);

    if (result is ApiSuccess<SuccessResponseModel>) {
      await storage.saveNotificationPreferences(admin: request.admin, job: request.job);
      // SnackbarUtil.showSuccess(result.data.message ?? '');
    } else if (result is ApiFailure<SuccessResponseModel>) {
      SnackbarUtil.showError(result.error.message);
    }
  }
}

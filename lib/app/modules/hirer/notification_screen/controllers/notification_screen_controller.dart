import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/core/utils/notification_service.dart';
import 'package:nas_iii/data/model/request_model/pagination_request.dart';
import 'package:nas_iii/data/model/response_model/notification_list_response.dart';
import 'package:nas_iii/domain/entities/enum/notification_type.dart';
import 'package:nas_iii/domain/entities/mixin/list_pagination_state.dart';
import 'package:nas_iii/domain/repositories/notification_repository.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

class NotificationScreenController extends GetxController
    with ListPaginationState<NotificationItem> {
  final notificationRepo = Get.find<NotificationRepository>();

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      NotificationService().resetNotificationCount();
    });
  }

  @override
  String get entityNamePlural => "No Notification Found";

  @override
  Future<List<NotificationItem>?> loadItems(int pageNumber) async {
    PaginationRequest request = PaginationRequest(page: pageNumber, limit: 10);
    final result = await notificationRepo.getNotificationList(request);

    if (result is ApiSuccess<NotificationListResponse>) {
      final newItems = result.data.data?.items ?? [];

      newItems.sort((a, b) {
        final t1 = a.timestamp ?? DateTime.now();
        final t2 = b.timestamp ?? DateTime.now();
        return t2.compareTo(t1);
      });

      return newItems;
    } else if (result is ApiFailure<NotificationListResponse>) {
      SnackbarUtil.showError(result.error.message);
    }

    return [];
  }

  @override
  Future<List<NotificationItem>?>? searchItems(String query, int pageNumber) {
    throw UnimplementedError();
  }

  String timeAgo(DateTime? time) {
    if (time == null) return "";
    final diff = DateTime.now().difference(time);

    if (diff.inSeconds < 60) return "Just now";
    if (diff.inMinutes < 60) return "${diff.inMinutes}m ago";
    if (diff.inHours < 24) return "${diff.inHours}h ago";
    return "${diff.inDays}d ago";
  }

  Future<void> manageRoutes(NotificationItem notificationItem) async {
    switch (notificationItem.data?.type) {
      case NotificationType.offer:
        final currentRoute = Get.previousRoute;
        const targetRoute = Routes.NEAR_BY_JOBS_SCREEN;

        if (currentRoute != targetRoute) {
          Get.toNamed(targetRoute);
        } else {
          Get.offNamedUntil(
            targetRoute,
            ModalRoute.withName(Routes.HOME_SCREEN),
          );
        }
        break;

      case NotificationType.adminChat:
        Get.toNamed(Routes.ADMIN_CHAT_SCREEN);

        break;

      case NotificationType.notification:
        Get.toNamed(Routes.HIRER_USER_ACTIVITY_SCREEN);

        break;

      default:
        print("Show normal notification details");
    }
  }
}

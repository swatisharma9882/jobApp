import 'package:nas_iii/core/api/api_client.dart';
import 'package:nas_iii/core/api/api_constants.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/notification_manage_request.dart';
import 'package:nas_iii/data/model/request_model/pagination_request.dart';
import 'package:nas_iii/data/model/response_model/notification_list_response.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';
import 'package:nas_iii/domain/repositories/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final ApiClient client;

  NotificationRepositoryImpl({required this.client});

  @override
  Future<ApiResult<NotificationListResponse>> getNotificationList(PaginationRequest request) async {
    final result = await client.get<NotificationListResponse>(
      ApiConstants.getAllNotifications,
      queryParameters: request.toJson(),
      fromJson: (json) => NotificationListResponse.fromJson(json),
    );
    return result;
  }

  @override
  Future<ApiResult<SuccessResponseModel>> manageNotificationPref(
    NotificationManageRequest request,
  ) async {
    final result = await client.post<SuccessResponseModel>(
      ApiConstants.manageNotification,
      data: request.toJson(),
      fromJson: (json) => SuccessResponseModel.fromJson(json),
    );
    return result;
  }
}

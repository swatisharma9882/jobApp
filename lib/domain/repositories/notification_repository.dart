import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/notification_manage_request.dart';
import 'package:nas_iii/data/model/request_model/pagination_request.dart';
import 'package:nas_iii/data/model/response_model/notification_list_response.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';

abstract class NotificationRepository {
  Future<ApiResult<NotificationListResponse>> getNotificationList(PaginationRequest request);

  Future<ApiResult<SuccessResponseModel>> manageNotificationPref(NotificationManageRequest request);
}

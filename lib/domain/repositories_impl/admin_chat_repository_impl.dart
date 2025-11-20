import 'package:nas_iii/core/api/api_client.dart';
import 'package:nas_iii/core/api/api_constants.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/admin_chat_request/get_chat_request.dart';
import 'package:nas_iii/data/model/request_model/admin_chat_request/send_message_request.dart';
import 'package:nas_iii/data/model/response_model/admin_chat_response/admin_chat_box_response.dart';
import 'package:nas_iii/data/model/response_model/admin_chat_response/admin_message_response.dart';
import 'package:nas_iii/data/model/response_model/admin_chat_response/chat_list_response.dart';
import 'package:nas_iii/domain/repositories/admin_chat_repository.dart';

class AdminChatRepositoryImpl extends AdminChatRepository {
  final ApiClient client;

  AdminChatRepositoryImpl({required this.client});

  @override
  Future<ApiResult<ChatMessagesResponseModel>> getAllChat(GetChatRequest request) async {
    final result = await client.get<ChatMessagesResponseModel>(
      ApiConstants.getChatById,
      queryParameters: request.toJson(),
      fromJson: (json) => ChatMessagesResponseModel.fromJson(json),
    );

    return result;
  }

  @override
  Future<ApiResult<ChatBoxResponseModel>> getChatBox() async {
    final result = await client.get<ChatBoxResponseModel>(
      ApiConstants.getChatBox,
      fromJson: (json) => ChatBoxResponseModel.fromJson(json),
    );

    return result;
  }

  @override
  Future<ApiResult<SendMessageResponseModel>> sendAdminMessage(
    SendMessageRequestModel request,
  ) async {
    final result = await client.post<SendMessageResponseModel>(
      ApiConstants.addMessage,
      data: request.toJson(),
      fromJson: (json) => SendMessageResponseModel.fromJson(json),
    );

    return result;
  }
}

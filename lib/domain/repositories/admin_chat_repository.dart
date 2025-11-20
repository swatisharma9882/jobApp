import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/admin_chat_request/get_chat_request.dart';
import 'package:nas_iii/data/model/request_model/admin_chat_request/send_message_request.dart';
import 'package:nas_iii/data/model/response_model/admin_chat_response/admin_chat_box_response.dart';
import 'package:nas_iii/data/model/response_model/admin_chat_response/admin_message_response.dart';
import 'package:nas_iii/data/model/response_model/admin_chat_response/chat_list_response.dart';

abstract class AdminChatRepository {
  Future<ApiResult<ChatBoxResponseModel>> getChatBox();

  Future<ApiResult<SendMessageResponseModel>> sendAdminMessage(SendMessageRequestModel request);

  Future<ApiResult<ChatMessagesResponseModel>> getAllChat(GetChatRequest request);
}

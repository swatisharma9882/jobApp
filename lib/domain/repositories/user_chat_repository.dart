import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/user_chat_request/block_unblock_user_request.dart';
import 'package:nas_iii/data/model/request_model/user_chat_request/get_user_chat_history.dart';
import 'package:nas_iii/data/model/request_model/user_chat_request/send_user_message_request.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';
import 'package:nas_iii/data/model/response_model/user_chat_response/all_user_history_response.dart';
import 'package:nas_iii/data/model/response_model/user_chat_response/send_user_message_response.dart';
import 'package:nas_iii/data/model/response_model/user_chat_response/user_all_chat_history.dart';

abstract class UserChatRepository {
  Future<ApiResult<UserListHistoryResponse>> getAllUserList();

  Future<ApiResult<SendUserResponse>> sendUserMessage(SendUserMessageRequest request);

  Future<ApiResult<UserAllChatHistoryResponse>> getAllChatHistory(GetUserChatHistory request);

  Future<ApiResult<SuccessResponseModel>> unblockUser(BlockUnblockUserRequest request);

  Future<ApiResult<SuccessResponseModel>> blockUser(BlockUnblockUserRequest request);

  Future<ApiResult<SuccessResponseModel>> deleteChatHistory(GetUserChatHistory request);
}

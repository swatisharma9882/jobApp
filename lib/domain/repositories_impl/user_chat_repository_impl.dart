import 'package:nas_iii/core/api/api_client.dart';
import 'package:nas_iii/core/api/api_constants.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/user_chat_request/block_unblock_user_request.dart';
import 'package:nas_iii/data/model/request_model/user_chat_request/get_user_chat_history.dart';
import 'package:nas_iii/data/model/request_model/user_chat_request/send_user_message_request.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';
import 'package:nas_iii/data/model/response_model/user_chat_response/all_user_history_response.dart';
import 'package:nas_iii/data/model/response_model/user_chat_response/send_user_message_response.dart';
import 'package:nas_iii/data/model/response_model/user_chat_response/user_all_chat_history.dart';
import 'package:nas_iii/domain/repositories/user_chat_repository.dart';

class UserChatRepositoryImpl extends UserChatRepository {
  final ApiClient client;

  UserChatRepositoryImpl({required this.client});

  @override
  Future<ApiResult<UserAllChatHistoryResponse>> getAllChatHistory(
    GetUserChatHistory request,
  ) async {
    final result = await client.get<UserAllChatHistoryResponse>(
      ApiConstants.getUserAllChatHistory,
      queryParameters: request.toJson(),
      fromJson: (json) => UserAllChatHistoryResponse.fromJson(json),
    );
    return result;
  }

  @override
  Future<ApiResult<UserListHistoryResponse>> getAllUserList() async {
    final result = await client.get<UserListHistoryResponse>(
      ApiConstants.getAllChatBox,
      fromJson: (json) => UserListHistoryResponse.fromJson(json),
    );
    return result;
  }

  @override
  Future<ApiResult<SendUserResponse>> sendUserMessage(SendUserMessageRequest request) async {
    final result = await client.post<SendUserResponse>(
      ApiConstants.sendUserMessage,
      data: request.toJson(),
      fromJson: (json) => SendUserResponse.fromJson(json),
    );
    return result;
  }

  @override
  Future<ApiResult<SuccessResponseModel>> blockUser(BlockUnblockUserRequest request) async {
    final result = await client.post<SuccessResponseModel>(
      ApiConstants.blockUser,
      data: request.toJson(),
      fromJson: (json) => SuccessResponseModel.fromJson(json),
    );
    return result;
  }

  @override
  Future<ApiResult<SuccessResponseModel>> unblockUser(BlockUnblockUserRequest request) async {
    final result = await client.post<SuccessResponseModel>(
      ApiConstants.unblockUser,
      data: request.toJson(),
      fromJson: (json) => SuccessResponseModel.fromJson(json),
    );
    return result;
  }

  @override
  Future<ApiResult<SuccessResponseModel>> deleteChatHistory(GetUserChatHistory request) async {
    final result = await client.post<SuccessResponseModel>(
      ApiConstants.deleteChatHistory,
      data: request.toJson(),
      fromJson: (json) => SuccessResponseModel.fromJson(json),
    );
    return result;
  }
}

import 'package:nas_iii/data/model/response_model/user_chat_response/send_user_message_response.dart';

class UserAllChatHistoryResponse {
  bool? success;
  UserChat? userChat;

  UserAllChatHistoryResponse({this.success, this.userChat});

  factory UserAllChatHistoryResponse.fromJson(Map<String, dynamic> json) {
    return UserAllChatHistoryResponse(
      success: json['success'] as bool?,
      userChat: json['data'] != null ? UserChat.fromJson(json['data']) : null,
    );
  }
}

class UserChat {
  int? totalPages;
  int? currentPage;
  List<UserChatData>? data;
  int? total;

  UserChat({this.totalPages, this.currentPage, this.data, this.total});

  factory UserChat.fromJson(Map<String, dynamic> json) {
    return UserChat(
      totalPages: json['totalPages'] as int?,
      currentPage: json['currentPage'] as int?,
      total: json['total'] as int?,
      data: (json['data'] as List<dynamic>?)
          ?.map((v) => UserChatData.fromJson(v as Map<String, dynamic>))
          .toList(),
    );
  }
}

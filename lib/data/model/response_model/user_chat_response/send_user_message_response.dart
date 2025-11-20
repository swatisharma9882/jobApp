import 'package:nas_iii/data/datasources/shared_preferences.dart';

class SendUserResponse {
  bool? success;
  String? message;
  UserChatData? chat;

  SendUserResponse({this.success, this.message, this.chat});

  factory SendUserResponse.fromJson(Map<String, dynamic> json) {
    return SendUserResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      chat: json['chat'] != null
          ? UserChatData.fromJson(json['chat'] as Map<String, dynamic>)
          : null,
    );
  }
}

class UserChatData {
  String? sender;
  String? receiver;
  String? message;
  String? chatBoxId;
  List<String>? deletedFor;
  String? sId;
  DateTime? timestamp;
  int? iV;
  final bool? block;
  final bool isSentByMe;

  UserChatData({
    this.sender,
    this.receiver,
    this.message,
    this.deletedFor,
    this.sId,
    this.timestamp,
    this.iV,
    this.block,
    this.chatBoxId,
    this.isSentByMe = false,
  });

  factory UserChatData.fromJson(Map<String, dynamic> json) {
    final senderId = json['sender'] as String?;
    final currentUserId = AppStorage().getUserId();

    return UserChatData(
      sender: senderId,
      receiver: json['receiver'] as String?,
      message: json['message'] as String?,
      chatBoxId: json['chatBoxId'] as String?,
      deletedFor: (json['deletedFor'] as List<dynamic>?)?.map((v) => v.toString()).toList(),
      sId: json['_id'] as String?,
      timestamp: json['timestamp'] != null ? DateTime.parse(json['timestamp']).toLocal() : null,
      iV: json['__v'] as int?,
      block: json['block'],
      isSentByMe: senderId == currentUserId,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sender': sender,
      'receiver': receiver,
      'message': message,
      'chatBoxId': chatBoxId,
      'deletedFor': deletedFor,
      '_id': sId,
      'timestamp': timestamp?.toIso8601String(),
      '__v': iV,
    };
  }
}

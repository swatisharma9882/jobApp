import 'package:nas_iii/domain/entities/enum/chat_event.dart';

class UserListHistoryResponse {
  bool? success;
  String? message;
  List<ChatUserData>? data;

  UserListHistoryResponse({this.success, this.message, this.data});

  UserListHistoryResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ChatUserData>[];
      json['data'].forEach((v) {
        data!.add(ChatUserData.fromJson(v));
      });
    }
  }
}

class ChatUserData {
  final String? id;
  final String? chatId;
  final String? name;
  final String? mobile;
  final String? profileImage;
  final String? lastMessage;
  final String? lastMessageAgo;
  final bool? isBlocked;
  final String? blockedBy;
  final BlockStatusType? blockStatus;

  ChatUserData({
    this.id,
    this.chatId,
    this.name,
    this.mobile,
    this.profileImage,
    this.lastMessage,
    this.lastMessageAgo,
    this.isBlocked,
    this.blockedBy,
    this.blockStatus,
  });

  factory ChatUserData.fromJson(Map<String, dynamic> json) {
    return ChatUserData(
      id: json['id'] as String?,
      chatId: json['chatId'] as String?,
      name: json['name'] as String?,
      mobile: json['mobile'] as String?,
      profileImage: json['profileImage'] as String?,
      lastMessage: json['lastMessage'] as String?,
      lastMessageAgo: json['lastMessageAgo'] as String?,
      isBlocked: json['isBlocked'] as bool?,
      blockedBy: json['blockedBy'] as String?,
      blockStatus: _parseBlockStatus(json['blockStatus'] as String?),
    );
  }

  static BlockStatusType _parseBlockStatus(String? status) {
    switch (status) {
      case 'you_blocked':
        return BlockStatusType.youBlocked;
      case 'blocked_you':
        return BlockStatusType.blockedYou;
      default:
        return BlockStatusType.none;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'chatId': chatId,
      'name': name,
      'mobile': mobile,
      'profileImage': profileImage,
      'lastMessage': lastMessage,
      'lastMessageAgo': lastMessageAgo,
      'isBlocked': isBlocked,
      'blockedBy': blockedBy,
      'blockStatus': blockStatus,
    };
  }
}

class ChatBoxResponseModel {
  final int? statusCode;
  final bool? status;
  final String? message;
  final ChatBoxData? data;

  ChatBoxResponseModel({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  factory ChatBoxResponseModel.fromJson(Map<String, dynamic> json) {
    return ChatBoxResponseModel(
      statusCode: json['statusCode'],
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? ChatBoxData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'statusCode': statusCode,
      'status': status,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class ChatBoxData {
  final UnreadCount? unreadCount;
  final String? id;
  final String? userId;
  final String? adminId;
  final String? lastMessage;
  final bool? isActive;
  final String? createdAt;
  final String? updatedAt;
  final int? v;

  ChatBoxData({
    this.unreadCount,
    this.id,
    this.userId,
    this.adminId,
    this.lastMessage,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory ChatBoxData.fromJson(Map<String, dynamic> json) {
    return ChatBoxData(
      unreadCount: json['unreadCount'] != null
          ? UnreadCount.fromJson(json['unreadCount'])
          : null,
      id: json['_id'],
      userId: json['userId'],
      adminId: json['adminId'],
      lastMessage: json['lastMessage'],
      isActive: json['isActive'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      v: json['__v'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'unreadCount': unreadCount?.toJson(),
      '_id': id,
      'userId': userId,
      'adminId': adminId,
      'lastMessage': lastMessage,
      'isActive': isActive,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }
}

class UnreadCount {
  final int? user;
  final int? admin;

  UnreadCount({this.user, this.admin});

  factory UnreadCount.fromJson(Map<String, dynamic> json) {
    return UnreadCount(
      user: json['user'],
      admin: json['admin'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user,
      'admin': admin,
    };
  }
}

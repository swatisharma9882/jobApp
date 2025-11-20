class SendMessageResponseModel {
  final bool? status;
  final String? message;
  final SendMessageData? data;

  SendMessageResponseModel({this.status, this.message, this.data});

  factory SendMessageResponseModel.fromJson(Map<String, dynamic> json) {
    return SendMessageResponseModel(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? SendMessageData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {'status': status, 'message': message, 'data': data?.toJson()};
  }
}

class SendMessageData {
  final ChatBox? chatBox;
  final Message? message;

  SendMessageData({this.chatBox, this.message});

  factory SendMessageData.fromJson(Map<String, dynamic> json) {
    return SendMessageData(
      chatBox: json['chatBox'] != null ? ChatBox.fromJson(json['chatBox']) : null,
      message: json['message'] != null ? Message.fromJson(json['message']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {'chatBox': chatBox?.toJson(), 'message': message?.toJson()};
  }
}

class ChatBox {
  final UnreadCount? unreadCount;
  final String? id;
  final String? userId;
  final String? adminId;
  final String? lastMessage;
  final bool? isActive;
  final String? createdAt;
  final String? updatedAt;
  final int? v;

  ChatBox({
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

  factory ChatBox.fromJson(Map<String, dynamic> json) {
    return ChatBox(
      unreadCount: json['unreadCount'] != null ? UnreadCount.fromJson(json['unreadCount']) : null,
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
    return UnreadCount(user: json['user'], admin: json['admin']);
  }

  Map<String, dynamic> toJson() {
    return {'user': user, 'admin': admin};
  }
}

class Message {
  final String? chatBoxId;
  final String? senderType;
  final String? messageType;
  final String? content;
  final bool? isRead;
  final String? id;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  Message({
    this.chatBoxId,
    this.senderType,
    this.messageType,
    this.content,
    this.isRead,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      chatBoxId: json['chatBoxId'],
      senderType: json['senderType'],
      messageType: json['messageType'],
      content: json['content'],
      isRead: json['isRead'],
      id: json['_id'],
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']).toLocal() : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']).toLocal() : null,
      v: json['__v'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'chatBoxId': chatBoxId,
      'senderType': senderType,
      'messageType': messageType,
      'content': content,
      'isRead': isRead,
      '_id': id,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }
}

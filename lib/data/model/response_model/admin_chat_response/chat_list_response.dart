class ChatMessagesResponseModel {
  final int? statusCode;
  final bool? status;
  final String? message;
  final ChatMessagesData? data;

  ChatMessagesResponseModel({this.statusCode, this.status, this.message, this.data});

  factory ChatMessagesResponseModel.fromJson(Map<String, dynamic> json) {
    return ChatMessagesResponseModel(
      statusCode: json['statusCode'],
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? ChatMessagesData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {'statusCode': statusCode, 'status': status, 'message': message, 'data': data?.toJson()};
  }
}

class ChatMessagesData {
  final int? totalDocuments;
  final int? totalPages;
  final int? currentPage;
  final List<ChatMessage>? chatMessageList;

  ChatMessagesData({this.totalDocuments, this.totalPages, this.currentPage, this.chatMessageList});

  factory ChatMessagesData.fromJson(Map<String, dynamic> json) {
    return ChatMessagesData(
      totalDocuments: json['totalDocuments'],
      totalPages: json['totalPages'],
      currentPage: json['currentPage'],
      chatMessageList: json['data'] != null
          ? List<ChatMessage>.from(json['data'].map((x) => ChatMessage.fromJson(x)))
          : [],

    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalDocuments': totalDocuments,
      'totalPages': totalPages,
      'currentPage': currentPage,
      'data': chatMessageList?.map((x) => x.toJson()).toList(),
    };
  }
}

class ChatMessage {
  final String? id;
  final String? chatBoxId;
  final String? senderType;
  final String? messageType;
  final String? content;
  final bool? isRead;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;
  final bool isSentByMe;

  ChatMessage({
    this.id,
    this.chatBoxId,
    this.senderType,
    this.messageType,
    this.content,
    this.isRead,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.isSentByMe=false
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['_id'],
      chatBoxId: json['chatBoxId'],
      senderType: json['senderType'],
      messageType: json['messageType'],
      content: json['content'],
      isRead: json['isRead'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt']).toLocal()
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt']).toLocal()
          : null,
      v: json['__v'],
      isSentByMe: json['senderType'] == 'user',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'chatBoxId': chatBoxId,
      'senderType': senderType,
      'messageType': messageType,
      'content': content,
      'isRead': isRead,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      '__v': v,
    };
  }
}


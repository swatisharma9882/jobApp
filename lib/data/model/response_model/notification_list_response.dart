import 'package:nas_iii/domain/entities/enum/notification_type.dart';

class NotificationListResponse {
  final int? statusCode;
  final bool? status;
  final String? message;
  final NotificationData? data;

  NotificationListResponse({this.statusCode, this.status, this.message, this.data});

  factory NotificationListResponse.fromJson(Map<String, dynamic> json) {
    return NotificationListResponse(
      statusCode: json['statusCode'] as int?,
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null ? NotificationData.fromJson(json['data']) : null,
    );
  }
}

class NotificationData {
  final int? totalDocuments;
  final int? totalPages;
  final int? currentPage;
  final List<NotificationItem>? items; // ✅ renamed for clarity

  NotificationData({
    this.totalDocuments,
    this.totalPages,
    this.currentPage,
    this.items,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) {
    return NotificationData(
      totalDocuments: json['totalDocuments'] as int?,
      totalPages: json['totalPages'] as int?,
      currentPage: json['currentPage'] as int?,
      items: (json['data'] as List<dynamic>?)
          ?.map((e) => NotificationItem.fromJson(e))
          .toList()
          ?? [],
    );
  }
}

class NotificationItem {
  final String? id;
  final String? userId;
  final Sender? sender;
  final String? jobId;
  final String? title;
  final String? description;
  final NotificationMeta? data;
  final DateTime? timestamp;

  NotificationItem({
    this.id,
    this.userId,
    this.sender,
    this.jobId,
    this.title,
    this.description,
    this.data,
    this.timestamp,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      id: json['_id'] as String?,
      userId: json['userId'] as String?,
      sender: json['sender'] != null ? Sender.fromJson(json['sender']) : null,
      jobId: json['jobId'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      data: json['data'] != null ? NotificationMeta.fromJson(json['data']) : null,
      timestamp: json['timestamp'] != null ? DateTime.parse(json['timestamp']) : null,
    );
  }
}

class Sender {
  final String? id;
  final String? email;
  final String? mobile;
  final String? name;
  final String? profilePhoto;

  Sender({
    this.id,
    this.email,
    this.mobile,
    this.name,
    this.profilePhoto,
  });

  factory Sender.fromJson(Map<String, dynamic> json) {
    return Sender(
      id: json['_id'] as String?,
      email: json['email'] as String?,
      name: json['name'] as String?,
      mobile: json['mobile'] as String?,
      profilePhoto: json['profilePhoto'] as String?,
    );
  }
}

class NotificationMeta {
  final NotificationType? type;

  NotificationMeta({this.type});

  factory NotificationMeta.fromJson(Map<String, dynamic> json) {
    return NotificationMeta(
      type: NotificationType.fromValue(json['type']),
    );
  }
}


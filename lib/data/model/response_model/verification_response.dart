class VerificationResponse {
  final int? statusCode;
  final bool? status;
  final String? message;
  final OtpData? data;

  VerificationResponse({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  factory VerificationResponse.fromJson(Map<String, dynamic> json) {
    return VerificationResponse(
      statusCode: json['statusCode'] as int?,
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null ? OtpData.fromJson(json['data']) : null,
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

class OtpData {
  final String? userId;
  final String? email;
  final String? type;
  final bool? isProfileCompleted;
  final String? profilePhoto;
  final String? name;

  OtpData({
    this.userId,
    this.email,
    this.type,
    this.isProfileCompleted,
    this.profilePhoto,
    this.name,
  });

  factory OtpData.fromJson(Map<String, dynamic> json) {
    return OtpData(
      userId: json['userId'] as String?,
      email: json['email'] as String?,
      type: json['type'] as String?,
      isProfileCompleted: json['isProfileCompleted'] as bool?,
      profilePhoto: json['profilePhoto'] as String?,
      name: json['name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'email': email,
      'type': type,
      'isProfileCompleted': isProfileCompleted,
      'profilePhoto': profilePhoto,
      'name' : name,
    };
  }
}

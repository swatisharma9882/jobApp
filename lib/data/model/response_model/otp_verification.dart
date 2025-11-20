class OtpVerifyResponse {
  final int? statusCode;
  final bool? status;
  final String? message;
  final OtpVerifyData? data;

  OtpVerifyResponse({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  factory OtpVerifyResponse.fromJson(Map<String, dynamic> json) {
    return OtpVerifyResponse(
      statusCode: json['statusCode'] as int?,
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null ? OtpVerifyData.fromJson(json['data']) : null,
    );
  }
}

class OtpVerifyData {
  final String? userId;
  final String? email;
  final String? token;

  OtpVerifyData({this.userId, this.email, this.token});

  factory OtpVerifyData.fromJson(Map<String, dynamic> json) {
    return OtpVerifyData(
      userId: json['userId'] as String?,
      email: json['email'] as String?,
      token: json['token'] as String?,
    );
  }
}

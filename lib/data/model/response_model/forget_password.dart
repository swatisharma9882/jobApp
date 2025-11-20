class ForgetPasswordResponse {
  final int? statusCode;
  final bool? status;
  final String? message;
  final ForgetPasswordData? data;

  ForgetPasswordResponse({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  factory ForgetPasswordResponse.fromJson(Map<String, dynamic> json) {
    return ForgetPasswordResponse(
      statusCode: json['statusCode'] as int?,
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? ForgetPasswordData.fromJson(json['data'])
          : null,
    );
  }
}

class ForgetPasswordData {
  final String? userId;
  final String? email;

  ForgetPasswordData({this.userId, this.email});

  factory ForgetPasswordData.fromJson(Map<String, dynamic> json) {
    return ForgetPasswordData(
      userId: json['userId'] as String?,
      email: json['email'] as String?,
    );
  }
}

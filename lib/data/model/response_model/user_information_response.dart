class UserInformationResponse {
  final int statusCode;
  final bool status;
  final String message;
  final UserInfoData? data;

  UserInformationResponse({
    required this.statusCode,
    required this.status,
    required this.message,
    this.data,
  });

  factory UserInformationResponse.fromJson(Map<String, dynamic> json) {
    return UserInformationResponse(
      statusCode: json['statusCode'] ?? 0,
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? UserInfoData.fromJson(json['data']) : null,
    );
  }
}

class UserInfoData {
  final String? userId;
  final bool? isProfileCompleted;

  UserInfoData({this.userId, this.isProfileCompleted});

  factory UserInfoData.fromJson(Map<String, dynamic> json) {
    return UserInfoData(
      userId: json['userId'] ?? '',
      isProfileCompleted: json['isProfileCompleted'] ?? false,
    );
  }
}

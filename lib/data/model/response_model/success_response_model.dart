class SuccessResponseModel {
  final int? statusCode;
  final bool? status;
  final String? message;

  SuccessResponseModel({this.statusCode, this.status, this.message});

  factory SuccessResponseModel.fromJson(Map<String, dynamic> json) {
    return SuccessResponseModel(
      statusCode: json['statusCode'] as int?,
      status: json['status'] as bool?,
      message: json['message'] as String?,
    );
  }
}

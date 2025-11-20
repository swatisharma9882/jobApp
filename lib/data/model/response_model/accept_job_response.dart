class AcceptJobResponse {
  final int statusCode;
  final bool status;
  final String message;
  final JobData? data;

  AcceptJobResponse({
    required this.statusCode,
    required this.status,
    required this.message,
    this.data,
  });

  factory AcceptJobResponse.fromJson(Map<String, dynamic> json) {
    return AcceptJobResponse(
      statusCode: json['statusCode'] ?? 0,
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? JobData.fromJson(json['data']) : null,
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

class JobData {
  final String jobId;
  final String acceptedBy;
  final String hirer;

  JobData({
    required this.jobId,
    required this.acceptedBy,
    required this.hirer,
  });

  factory JobData.fromJson(Map<String, dynamic> json) {
    return JobData(
      jobId: json['jobId'] ?? '',
      acceptedBy: json['acceptedBy'] ?? '',
      hirer: json['hirer'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'jobId': jobId,
      'acceptedBy': acceptedBy,
      'hirer': hirer,
    };
  }
}

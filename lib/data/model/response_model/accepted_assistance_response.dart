class AcceptedAssistanceResponse {
  int? statusCode;
  bool? status;
  String? message;
  AssistanceUserData? data;

  AcceptedAssistanceResponse({this.statusCode, this.status, this.message, this.data});

  AcceptedAssistanceResponse.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? AssistanceUserData.fromJson(json['data']) : null;
  }
}

class AssistanceUserData {
  String? jobId;
  String? selectedAssistant;

  AssistanceUserData({this.jobId, this.selectedAssistant});

  AssistanceUserData.fromJson(Map<String, dynamic> json) {
    jobId = json['jobId'];
    selectedAssistant = json['selectedAssistant'];
  }
}

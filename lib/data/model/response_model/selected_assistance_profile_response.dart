import 'package:nas_iii/data/model/response_model/applied_assistance_list_response.dart';

class SelectedAssistanceProfileResponse {
  int? statusCode;
  bool? status;
  String? message;
  AcceptedUsers? data;

  SelectedAssistanceProfileResponse({this.statusCode, this.status, this.message, this.data});

  SelectedAssistanceProfileResponse.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? AcceptedUsers.fromJson(json['data']) : null;
  }


}

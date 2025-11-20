class JobResponseModel {
  int? statusCode;
  bool? status;
  String? message;
  Data? data;

  JobResponseModel({this.statusCode, this.status, this.message, this.data});

  JobResponseModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }


}

class Data {
  String? jobId;
  String? title;
  String? hirer;

  Data({this.jobId, this.title, this.hirer});

  Data.fromJson(Map<String, dynamic> json) {
    jobId = json['jobId'];
    title = json['title'];
    hirer = json['hirer'];
  }


}

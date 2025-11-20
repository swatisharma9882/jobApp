class MarkJobCompleteResponse {
  int? statusCode;
  bool? status;
  String? message;
  JobCompleteData? data;

  MarkJobCompleteResponse({
    this.statusCode,
    this.status,
    this.message,
    this.data,
  });

  factory MarkJobCompleteResponse.fromJson(Map<String, dynamic> json) {
    return MarkJobCompleteResponse(
      statusCode: json['statusCode'],
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? JobCompleteData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "statusCode": statusCode,
      "status": status,
      "message": message,
      "data": data?.toJson(),
    };
  }
}

class JobCompleteData {
  String? jobId;
  String? status;
  UserInfo? hirer;
  UserInfo? selectedAssistant;

  JobCompleteData({
    this.jobId,
    this.status,
    this.hirer,
    this.selectedAssistant,
  });

  factory JobCompleteData.fromJson(Map<String, dynamic> json) {
    return JobCompleteData(
      jobId: json['jobId'],
      status: json['status'],
      hirer: json['hirer'] != null ? UserInfo.fromJson(json['hirer']) : null,
      selectedAssistant: json['selectedAssistant'] != null
          ? UserInfo.fromJson(json['selectedAssistant'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "jobId": jobId,
      "status": status,
      "hirer": hirer?.toJson(),
      "selectedAssistant": selectedAssistant?.toJson(),
    };
  }
}

class UserInfo {
  String? id;
  String? email;
  String? mobile;
  String? name;
  String? profilePhoto;
  double? rating;
  String? fcmToken;

  UserInfo({
    this.id,
    this.email,
    this.mobile,
    this.name,
    this.profilePhoto,
    this.rating,
    this.fcmToken,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) {
    return UserInfo(
      id: json['_id'],
      email: json['email'],
      mobile: json['mobile'],
      name: json['name'],
      profilePhoto: json['profilePhoto'],
      rating: (json['rating'] is int) ? (json['rating'] as int).toDouble() : json['rating'],
      fcmToken: json['fcmToken'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "email": email,
      "mobile": mobile,
      "name": name,
      "profilePhoto": profilePhoto,
      "rating": rating,
      "fcmToken": fcmToken,
    };
  }
}

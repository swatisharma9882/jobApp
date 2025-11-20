class ReviewResponse {
  final int? statusCode;
  final bool? status;
  final String? message;
  final Data? data;

  ReviewResponse({this.statusCode, this.status, this.message, this.data});

  factory ReviewResponse.fromJson(Map<String, dynamic> json) {
    return ReviewResponse(
      statusCode: json['statusCode'],
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['statusCode'] = statusCode;
    json['status'] = status;
    json['message'] = message;
    if (data != null) {
      json['data'] = data!.toJson();
    }
    return json;
  }
}

class Data {
  final String? jobId;
  final String? selectedAssistant;
  final UserReview? userReview;

  Data({this.jobId, this.selectedAssistant, this.userReview});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      jobId: json['jobId'],
      selectedAssistant: json['selectedAssistant'],
      userReview: json['userReview'] != null ? UserReview.fromJson(json['userReview']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['jobId'] = jobId;
    json['selectedAssistant'] = selectedAssistant;
    if (userReview != null) {
      json['userReview'] = userReview!.toJson();
    }
    return json;
  }
}

class UserReview {
  final double? rating;
  final String? comment;

  UserReview({this.rating, this.comment});

  factory UserReview.fromJson(Map<String, dynamic> json) {
    return UserReview(rating: (json['rating'] as num?)?.toDouble(), comment: json['comment']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['rating'] = rating;
    json['comment'] = comment;
    return json;
  }
}

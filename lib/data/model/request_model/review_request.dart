class ReviewRequest {
  final String jobId;
  final String? userId;
  final String? hirerId;
  final double? rating;
  final String? comment;

  ReviewRequest({
    required this.jobId,
    this.userId,
    this.hirerId,
    required this.rating,
    this.comment,
  });

  factory ReviewRequest.fromJson(Map<String, dynamic> json) {
    return ReviewRequest(
      jobId: json['jobId'] ?? '',
      userId: json['userId'],
      hirerId: json['hirerId'],
      rating : (json['rating'] as num?)?.toDouble(),
      comment: json['comment'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "jobId": jobId,
      if (userId != null && userId!.isNotEmpty) "userId": userId,
      if (hirerId != null && hirerId!.isNotEmpty) "hirerId": hirerId,
      "rating": rating,
      if (comment != null && comment!.trim().isNotEmpty) "comment": comment,
    };
  }
}

class JobRequest {
  final String? jobId;
  final String? userId;
  final String? userTitle;

  JobRequest({this.jobId, this.userId, this.userTitle});

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    if (userId != null) {
      data['userId'] = userId ?? '';
    }
    if (jobId != null) {
      data['jobId'] = jobId ?? '';
    }

    if (userTitle != null) {
      data['title'] = userTitle ?? '';
    }
    return data;
  }
}

class JobDetailsAcceptRequest {
  final String? jobId;
  final String? id;

  JobDetailsAcceptRequest({this.jobId, this.id});

  Map<String, dynamic> toJson() {
    if (id != null && id!.isNotEmpty) {
      return {'id': id};
    } else if (jobId != null && jobId!.isNotEmpty) {
      return {'jobId': jobId};
    } else {
      return {};
    }
  }
}

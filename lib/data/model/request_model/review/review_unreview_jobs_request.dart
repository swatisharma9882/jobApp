class JobsRequest {
  final String type;

  JobsRequest({required this.type});

  factory JobsRequest.fromJson(Map<String, dynamic> json) {
    return JobsRequest(
      type: json['type'] as String,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'type': type,
    };
  }
}

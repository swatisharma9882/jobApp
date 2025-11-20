class SendUserMessageRequest {
  String? receiver;
  String? message;

  SendUserMessageRequest({this.receiver, this.message});

  factory SendUserMessageRequest.fromJson(Map<String, dynamic> json) {
    return SendUserMessageRequest(
      receiver: json['receiver'] as String?,
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'receiver': receiver,
      'message': message,
    };
  }
}

class SendMessageRequestModel {
  final String userId;
  final String? senderType;
  final String chatBoxId;
  final String content;
  final String messageType;

  SendMessageRequestModel({
    required this.userId,
     this.senderType="user",
    required this.chatBoxId,
    required this.content,
     this.messageType='text',
  });



  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'senderType': senderType,
      'chatBoxId': chatBoxId,
      'content': content,
      'messageType': messageType,
    };
  }
}

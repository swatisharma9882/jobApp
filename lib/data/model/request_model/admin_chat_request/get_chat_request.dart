class GetChatRequest {
  final String chatBoxId;

  GetChatRequest({required this.chatBoxId});

  Map<String, dynamic> toJson() {
    return {'chatBoxId': chatBoxId};
  }
}

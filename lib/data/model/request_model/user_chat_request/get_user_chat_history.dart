class GetUserChatHistory {
  final String receiver;

  GetUserChatHistory({required this.receiver});

  Map<String, dynamic> toJson() {
    return {'receiver': receiver};
  }
}

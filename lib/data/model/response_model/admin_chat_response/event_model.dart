class ChatEvent {
  final ChatText text;
  final DateTime timestamp;

  ChatEvent({
    required this.text,
    required this.timestamp,
  });

  factory ChatEvent.fromJson(Map<String, dynamic> json) {
    return ChatEvent(
      text: ChatText.fromJson(json['text'] ?? {}),
      timestamp: DateTime.tryParse(json['timestamp'] ?? '')?.toLocal() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text.toJson(),
      'timestamp': timestamp.toUtc().toIso8601String(),
    };
  }
}

class ChatText {
  final String chatBoxId;
  final String? sender;
  final String? senderType;
  final String? message;
  final String? content;
  final String? messageType;
  final bool? isBlocked;

  ChatText({
    required this.chatBoxId,
    this.sender,
    this.senderType,
    this.message,
    this.content,
    this.messageType,
    this.isBlocked
  });

  factory ChatText.fromJson(Map<String, dynamic> json) {
    return ChatText(
      chatBoxId: json['chatBoxId'] ?? '',
      sender: json['sender'],
      senderType: json['senderType'],
      message: json['message'] ?? json['content'],
      content: json['content'] ?? json['message'],
      messageType: json['messageType'],
      isBlocked: json['isBlocked'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'chatBoxId': chatBoxId,
      if (sender != null) 'sender': sender,
      if (senderType != null) 'senderType': senderType,
      if (message != null) 'message': message,
      if (content != null) 'content': content,
      if (messageType != null) 'messageType': messageType,
    };
  }
}

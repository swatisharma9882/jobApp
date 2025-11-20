class ContactUsResponse {
  final String title;
  final String content;

  ContactUsResponse({required this.title, required this.content});

  factory ContactUsResponse.fromMap(Map<String, String> map) {
    return ContactUsResponse(title: map['title'] ?? '', content: map['content'] ?? '');
  }

  Map<String, String> toMap() => {'title': title, 'content': content};
}

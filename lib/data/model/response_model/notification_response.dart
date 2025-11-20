class NotificationModel {
  final String message;
  final DateTime dateTime;
  final String? userImage;

  NotificationModel({
    required this.message,
    required this.dateTime,
    this.userImage,
  });
  String get timeAgo {
    final duration = DateTime.now().difference(dateTime);
    if (duration.inSeconds < 60) return '${duration.inSeconds}s ago';
    if (duration.inMinutes < 60) return '${duration.inMinutes}m ago';
    if (duration.inHours < 24) return '${duration.inHours}h ago';
    return '${duration.inDays}d ago';
  }
}
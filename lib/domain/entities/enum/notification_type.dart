enum NotificationType {
  notification("Notification"),
  offer("Offer"),
  adminChat("AdminChat");

  final String value;
  const NotificationType(this.value);

  static NotificationType fromValue(String? value) {
    return NotificationType.values.firstWhere(
          (e) => e.value.toLowerCase() == value?.toLowerCase(),
      orElse: () => NotificationType.notification,
    );
  }
}

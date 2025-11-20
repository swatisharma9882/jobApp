class NotificationManageRequest {
  final int admin;
  final int job;

  NotificationManageRequest({
    required this.admin,
    required this.job,
  });

  Map<String, dynamic> toJson() {
    return {
      "admin": admin,
      "job": job,
    };
  }
}

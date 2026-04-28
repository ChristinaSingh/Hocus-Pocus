class NotificationUnreadModel {
  final int? status;
  final String? message;
  final NotificationUnreadData? data;

  NotificationUnreadModel({
    this.status,
    this.message,
    this.data,
  });

  factory NotificationUnreadModel.fromJson(Map<String, dynamic> json) {
    return NotificationUnreadModel(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? NotificationUnreadData.fromJson(json['data']) : null,
    );
  }
}

class NotificationUnreadData {
  final int? count;
  final bool? notificationsEnabled;

  NotificationUnreadData({
    this.count,
    this.notificationsEnabled,
  });

  factory NotificationUnreadData.fromJson(Map<String, dynamic> json) {
    return NotificationUnreadData(
      count: json['count'],
      notificationsEnabled: json['notifications_enabled'],
    );
  }
}

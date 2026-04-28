class NotificationResponse {
  final int? status;
  final String? message;
  final List<NotificationItem> data;

  NotificationResponse({
    this.status,
    this.message,
    required this.data,
  });

  factory NotificationResponse.fromJson(Map<String, dynamic> json) {
    return NotificationResponse(
      status:  json['status'],
      message: json['message'],
      data: json['data'] is List
          ? (json['data'] as List)
          .map((e) => NotificationItem.fromJson(e as Map<String, dynamic>))
          .toList()
          : [],
    );
  }

  bool get notificationsEnabled => status == 1;
}

class NotificationItem {
  final int? id;
  final String? title;
  final String? message;
  final bool? isRead;
  final String? type;
  final String? createdAt;

  NotificationItem({
    this.id,
    this.title,
    this.message,
    this.isRead,
    this.type,
    this.createdAt,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) {
    return NotificationItem(
      id:        json['id'],
      title:     json['title'],
      message:   json['message'] ?? json['body'],
      isRead:    json['is_read'] ?? json['isRead'],
      type:      json['type'],
      createdAt: json['created_at'] ?? json['createdAt'],
    );
  }

  /// Returns a copy with isRead = true
  NotificationItem copyWithRead() => NotificationItem(
    id:        id,
    title:     title,
    message:   message,
    isRead:    true,
    type:      type,
    createdAt: createdAt,
  );
}

/// Generic API response for action endpoints (mark-read, delete, delete-all)
class ActionResponse {
  final int status;
  final String message;

  ActionResponse({required this.status, required this.message});

  factory ActionResponse.fromJson(Map<String, dynamic> json) =>
      ActionResponse(
        status:  json['status'] as int? ?? 0,
        message: json['message'] as String? ?? '',
      );

  bool get isSuccess => status == 1;
}
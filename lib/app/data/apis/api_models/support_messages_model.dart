class SupportMessagesModel {
  final int? status;
  final int? total;
  final List<SupportMessage>? messages;

  SupportMessagesModel({this.status, this.total, this.messages});

  factory SupportMessagesModel.fromJson(Map<String, dynamic> json) {
    return SupportMessagesModel(
      status: json['status'],
      total: json['total'],
      messages: json['messages'] != null
          ? (json['messages'] as List)
          .map((e) => SupportMessage.fromJson(e))
          .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'total': total,
      'messages': messages?.map((e) => e.toJson()).toList(),
    };
  }
}

class SupportMessage {
  final int? id;
  final String? subject;
  final String? message;
  final String? createdAt;

  SupportMessage({this.id, this.subject, this.message, this.createdAt});

  factory SupportMessage.fromJson(Map<String, dynamic> json) {
    return SupportMessage(
      id: json['id'],
      subject: json['subject'],
      message: json['message'],
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subject': subject,
      'message': message,
      'created_at': createdAt,
    };
  }

  /// Returns a formatted date string like "25 Feb 2026, 01:18 PM"
  String get formattedDate {
    try {
      final dt = DateTime.parse(createdAt ?? '');
      final day = dt.day.toString().padLeft(2, '0');
      final months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      final month = months[dt.month - 1];
      final year = dt.year;
      final hour = dt.hour > 12 ? dt.hour - 12 : (dt.hour == 0 ? 12 : dt.hour);
      final minute = dt.minute.toString().padLeft(2, '0');
      final period = dt.hour >= 12 ? 'PM' : 'AM';
      return '$day $month $year, ${hour.toString().padLeft(2, '0')}:$minute $period';
    } catch (_) {
      return createdAt ?? '';
    }
  }
}
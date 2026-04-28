class HistoryModel {
  final int status;
  final int total;
  final List<ReadingItem> readings;

  HistoryModel({
    required this.status,
    required this.total,
    required this.readings,
  });

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    return HistoryModel(
      status: json['status'] ?? 0,
      total: json['total'] ?? 0,
      readings: (json['readings'] as List<dynamic>? ?? [])
          .map((e) => ReadingItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class ReadingItem {
  final int id;
  final int readingTypeId;
  final String readingType;
  final String icon;
  final String question;
  final String resultPreview;
  final String createdAt;
  final String formattedDate;
  final String formattedTime;

  ReadingItem({
    required this.id,
    required this.readingTypeId,
    required this.readingType,
    required this.icon,
    required this.question,
    required this.resultPreview,
    required this.createdAt,
    required this.formattedDate,
    required this.formattedTime,
  });

  factory ReadingItem.fromJson(Map<String, dynamic> json) {
    return ReadingItem(
      id: json['id'] ?? 0,
      readingTypeId: json['reading_type_id'] ?? 0,
      readingType: json['reading_type'] ?? '',
      icon: json['icon'] ?? '',
      question: json['question'] ?? '',
      resultPreview: json['result_preview'] ?? '',
      createdAt: json['created_at'] ?? '',
      formattedDate: json['formatted_date'] ?? '',
      formattedTime: json['formatted_time'] ?? '',
    );
  }
}

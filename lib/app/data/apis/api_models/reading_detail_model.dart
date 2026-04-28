class ReadingDetailModel {
  final int status;
  final ReadingDetail reading;

  ReadingDetailModel({required this.status, required this.reading});

  factory ReadingDetailModel.fromJson(Map<String, dynamic> json) {
    return ReadingDetailModel(
      status: json['status'] ?? 0,
      reading: ReadingDetail.fromJson(
          json['reading'] as Map<String, dynamic>? ?? {}),
    );
  }
}

class ReadingDetail {
  final int id;
  final String readingType;
  final String question;
  final String result;
  final String createdAt;

  ReadingDetail({
    required this.id,
    required this.readingType,
    required this.question,
    required this.result,
    required this.createdAt,
  });

  factory ReadingDetail.fromJson(Map<String, dynamic> json) {
    return ReadingDetail(
      id: json['id'] ?? 0,
      readingType: json['reading_type'] ?? '',
      question: json['question'] ?? '',
      result: json['result'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }
}

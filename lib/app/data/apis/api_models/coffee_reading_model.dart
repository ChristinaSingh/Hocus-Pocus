class CoffeeReadingModel {
  final int status;
  final String message;
  final CoffeeReadingData? reading;
  final int? remainingTokens;

  CoffeeReadingModel({
    required this.status,
    required this.message,
    this.reading,
    this.remainingTokens,
  });

  factory CoffeeReadingModel.fromJson(Map<String, dynamic> json) {
    return CoffeeReadingModel(
      status: json['status'] ?? 0,
      message: json['message'] ?? '',
      reading: json['reading'] != null
          ? CoffeeReadingData.fromJson(json['reading'])
          : null,
      remainingTokens: json['remaining_tokens'],
    );
  }
}

class CoffeeReadingData {
  final int id;
  final String type;
  final String category;
  final int imagesUploaded;
  final String accuracyLevel;
  final List<String> symbolsDetected;
  final String interpretation;
  final String createdAt;

  CoffeeReadingData({
    required this.id,
    required this.type,
    required this.category,
    required this.imagesUploaded,
    required this.accuracyLevel,
    required this.symbolsDetected,
    required this.interpretation,
    required this.createdAt,
  });

  factory CoffeeReadingData.fromJson(Map<String, dynamic> json) {
    return CoffeeReadingData(
      id: json['id'] ?? 0,
      type: json['type'] ?? '',
      category: json['category'] ?? '',
      imagesUploaded: json['images_uploaded'] ?? 0,
      accuracyLevel: json['accuracy_level'] ?? '',
      symbolsDetected: json['symbols_detected'] != null
          ? List<String>.from(json['symbols_detected'])
          : [],
      interpretation: json['interpretation'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }
}
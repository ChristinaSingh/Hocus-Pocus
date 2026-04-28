class KatrinaReadingModel {
  int? status;
  KatrinaReadingData? reading;
  int? remainingTokens;

  KatrinaReadingModel({this.status, this.reading, this.remainingTokens});

  KatrinaReadingModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    reading = json['reading'] != null ? KatrinaReadingData.fromJson(json['reading']) : null;
    remainingTokens = json['remaining_tokens'];
  }
}

class KatrinaReadingData {
  int? id;
  String? type;
  String? question;
  String? focusArea;
  List<KatrinaReadingCard>? cards;
  String? interpretation;
  String? createdAt;

  KatrinaReadingData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    question = json['question'];
    focusArea = json['focus_area'];
    if (json['cards'] != null) {
      cards = <KatrinaReadingCard>[];
      json['cards'].forEach((v) => cards!.add(KatrinaReadingCard.fromJson(v)));
    }
    interpretation = json['interpretation'];
    createdAt = json['created_at'];
  }
}

class KatrinaReadingCard {
  int? position;
  String? positionMeaning;
  int? cardId;
  String? cardName;
  String? cardImage;
  String? meaning;
  List<String>? keywords;

  KatrinaReadingCard.fromJson(Map<String, dynamic> json) {
    position = json['position'];
    positionMeaning = json['position_meaning'];
    cardId = json['card_id'];
    cardName = json['name'];
    cardImage = json['image'];
    meaning = json['meaning'];
    if (json['keywords'] != null) {
      final raw = json['keywords'].toString();
      keywords = raw.split(',').map((k) => k.trim()).where((k) => k.isNotEmpty).toList();
    }
  }

  String get cardImageUrl {
    if (cardImage == null || cardImage!.isEmpty) return '';
    if (cardImage!.startsWith('http')) return cardImage!;
    final path = cardImage!.startsWith('/') ? cardImage! : '/$cardImage';
    return 'https://api.hocuspocusapp.com$path';
  }
}
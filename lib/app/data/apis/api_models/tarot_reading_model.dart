class TarotReadingModel {
  int? status;
  ReadingData? reading;
  int? remainingTokens;

  TarotReadingModel({this.status, this.reading, this.remainingTokens});

  TarotReadingModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    reading = json['reading'] != null ? ReadingData.fromJson(json['reading']) : null;
    remainingTokens = json['remaining_tokens'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['status'] = status;
    if (reading != null) data['reading'] = reading!.toJson();
    data['remaining_tokens'] = remainingTokens;
    return data;
  }
}

class ReadingData {
  int? id;
  String? type;
  String? question;
  List<ReadingCard>? cards;
  String? interpretation; // ← was fullDescription
  String? createdAt;

  ReadingData({this.id, this.type, this.question, this.cards, this.interpretation, this.createdAt});

  ReadingData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    question = json['question'];
    if (json['cards'] != null) {
      cards = <ReadingCard>[];
      json['cards'].forEach((v) => cards!.add(ReadingCard.fromJson(v)));
    }
    interpretation = json['interpretation'];   // ← was json['full_description']
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['type'] = type;
    data['question'] = question;
    if (cards != null) data['cards'] = cards!.map((v) => v.toJson()).toList();
    data['interpretation'] = interpretation;
    data['created_at'] = createdAt;
    return data;
  }
}

class ReadingCard {
  int? position;
  int? deckPosition;
  String? positionMeaning;
  int? cardId;
  String? cardName;        // ← json['name']
  String? cardImage;       // ← json['image']
  bool? isReversed;
  String? meaning;         // ← json['meaning_used']
  String? description;
  String? uprightMeaning;
  String? reversedMeaning;
  List<String>? keywords;  // ← parsed from comma-separated string

  ReadingCard({
    this.position,
    this.deckPosition,
    this.positionMeaning,
    this.cardId,
    this.cardName,
    this.cardImage,
    this.isReversed,
    this.meaning,
    this.description,
    this.uprightMeaning,
    this.reversedMeaning,
    this.keywords,
  });

  ReadingCard.fromJson(Map<String, dynamic> json) {
    position = json['position'];
    deckPosition = json['deck_position'];
    positionMeaning = json['position_meaning'];
    cardId = json['card_id'];
    cardName = json['name'];             // ← was json['card_name']
    cardImage = json['image'];           // ← was json['card_image']
    isReversed = json['is_reversed'];
    meaning = json['meaning_used'];      // ← was json['meaning']
    description = json['description'];
    uprightMeaning = json['upright_meaning'];
    reversedMeaning = json['reversed_meaning'];

    // keywords is a comma-separated STRING, not a List
    if (json['keywords'] != null) {
      final raw = json['keywords'].toString();
      keywords = raw.split(',').map((k) => k.trim()).where((k) => k.isNotEmpty).toList();
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'position': position,
      'deck_position': deckPosition,
      'position_meaning': positionMeaning,
      'card_id': cardId,
      'name': cardName,
      'image': cardImage,
      'is_reversed': isReversed,
      'meaning_used': meaning,
      'description': description,
      'upright_meaning': uprightMeaning,
      'reversed_meaning': reversedMeaning,
      'keywords': keywords?.join(', '),
    };
  }

  /// Correct image URL: https://api.hocuspocusapp.com + /tarot-images/08_Strength.png
  String get cardImageUrl {
    if (cardImage == null || cardImage!.isEmpty) return '';
    if (cardImage!.startsWith('http')) return cardImage!;
    final path = cardImage!.startsWith('/') ? cardImage! : '/$cardImage';
    return 'https://api.hocuspocusapp.com$path';
  }
}
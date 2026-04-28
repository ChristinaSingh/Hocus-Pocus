class TarotDeckModel {
  int? status;
  String? message;
  int? totalCards;
  List<DeckCard>? cards;

  TarotDeckModel({this.status, this.message, this.totalCards, this.cards});

  TarotDeckModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    totalCards = json['total_cards'];
    if (json['cards'] != null) {
      cards = <DeckCard>[];
      json['cards'].forEach((v) => cards!.add(DeckCard.fromJson(v)));
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['status'] = status;
    data['message'] = message;
    data['total_cards'] = totalCards;
    if (cards != null) data['cards'] = cards!.map((v) => v.toJson()).toList();
    return data;
  }
}

class DeckCard {
  int? position;
  int? cardId;
  bool? isFaceDown;
  String? backImage;

  DeckCard({this.position, this.cardId, this.isFaceDown, this.backImage});

  DeckCard.fromJson(Map<String, dynamic> json) {
    position = json['position'];
    cardId = json['card_id'];
    isFaceDown = json['is_face_down'];
    backImage = json['back_image'];
  }

  Map<String, dynamic> toJson() => {
    'position': position,
    'card_id': cardId,
    'is_face_down': isFaceDown,
    'back_image': backImage,
  };

  // Deck back image — served from hocuspocus path
  String get backImageUrl {
    if (backImage == null || backImage!.isEmpty) return '';
    if (backImage!.startsWith('http')) return backImage!;
    return 'https://api.hocuspocusapp.com/$backImage';
  }

  // Display name since deck doesn't have names (face down)
  String get displayName => 'Card $position';
}
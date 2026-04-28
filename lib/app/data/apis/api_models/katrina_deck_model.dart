class KatrinaDeckModel {
  int? status;
  String? message;
  int? totalCards;
  List<KatrinaCard>? cards;

  KatrinaDeckModel({this.status, this.message, this.totalCards, this.cards});

  KatrinaDeckModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    totalCards = json['total_cards'];
    if (json['cards'] != null) {
      cards = <KatrinaCard>[];
      json['cards'].forEach((v) => cards!.add(KatrinaCard.fromJson(v)));
    }
  }
}

class KatrinaCard {
  int? position;
  int? cardId;
  bool? isFaceDown;
  String? backImage;

  KatrinaCard({this.position, this.cardId, this.isFaceDown, this.backImage});

  KatrinaCard.fromJson(Map<String, dynamic> json) {
    position = json['position'];
    cardId = json['card_id'];
    isFaceDown = json['is_face_down'];
    backImage = json['back_image'];
  }

  String get backImageUrl {
    if (backImage == null || backImage!.isEmpty) return '';
    if (backImage!.startsWith('http')) return backImage!;
    final path = backImage!.startsWith('/') ? backImage! : '/$backImage';
    return 'https://api.hocuspocusapp.com$path';
  }

  String get displayName => 'Card $position';
}
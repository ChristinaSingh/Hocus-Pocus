class GetTarotDataModel {
  int? status;
  CategoryDetail? category;
  int? userTokens;
  List<CategoryCards>? cards;

  GetTarotDataModel({this.status, this.category, this.userTokens, this.cards});

  GetTarotDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    category = json['category'] != null
        ? CategoryDetail.fromJson(json['category'])
        : null;
    userTokens = json['user_tokens'];
    if (json['cards'] != null) {
      cards = <CategoryCards>[];
      json['cards'].forEach((v) {
        cards!.add(CategoryCards.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['status'] = status;
    if (category != null) data['category'] = category!.toJson();
    data['user_tokens'] = userTokens;
    if (cards != null) data['cards'] = cards!.map((v) => v.toJson()).toList();
    return data;
  }
}

class CategoryDetail {
  int? id;
  String? name;
  String? subtitle;
  String? icon;
  int? tokenCost;
  bool? isFreeDaily;
  String? description;
  int? totalCards;
  bool? userCanAfford;

  CategoryDetail({
    this.id,
    this.name,
    this.subtitle,
    this.icon,
    this.tokenCost,
    this.isFreeDaily,
    this.description,
    this.totalCards,
    this.userCanAfford,
  });

  CategoryDetail.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    subtitle = json['subtitle'];
    icon = json['icon']?.toString();
    tokenCost = json['token_cost'];
    isFreeDaily = json['is_free_daily'];
    description = json['description'];
    totalCards = json['total_cards'];
    userCanAfford = json['user_can_afford'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['name'] = name;
    data['subtitle'] = subtitle;
    data['icon'] = icon;
    data['token_cost'] = tokenCost;
    data['is_free_daily'] = isFreeDaily;
    data['description'] = description;
    data['total_cards'] = totalCards;
    data['user_can_afford'] = userCanAfford;
    return data;
  }
}

class CategoryCards {
  int? id;
  String? name;
  String? image;
  List<String>? keywords;

  CategoryCards({this.id, this.name, this.image, this.keywords});

  CategoryCards.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
    if (json['keywords'] != null) {
      keywords = List<String>.from(json['keywords']);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['name'] = name;
    data['image'] = image;
    data['keywords'] = keywords;
    return data;
  }
}
class HomeDataModel {
  int? status;
  String? greeting;
  User? user;
  int? tokenBalance;         // ← flat int, not nested object
  List<Categories>? categories;

  HomeDataModel({this.status, this.greeting, this.user, this.tokenBalance, this.categories});

  HomeDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    greeting = json['greeting'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    tokenBalance = json['token_balance'];          // ← was json['tokens']
    if (json['main_cards'] != null) {              // ← was json['categories']
      categories = <Categories>[];
      json['main_cards'].forEach((v) {
        categories!.add(Categories.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['status'] = status;
    data['greeting'] = greeting;
    if (user != null) data['user'] = user!.toJson();
    data['token_balance'] = tokenBalance;
    if (categories != null) {
      data['main_cards'] = categories!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class User {
  int? id;
  String? email;
  String? fullName;
  String? zodiacSign;
  String? gender;
  bool? isVerified;
  bool? profileCompleted;

  User({this.id, this.email, this.fullName, this.zodiacSign, this.gender, this.isVerified, this.profileCompleted});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    fullName = json['full_name'];
    zodiacSign = json['zodiac_sign'];
    gender = json['gender'];
    isVerified = json['is_verified'];              // ← was json['verified']
    profileCompleted = json['profile_completed'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'full_name': fullName,
      'zodiac_sign': zodiacSign,
      'gender': gender,
      'is_verified': isVerified,
      'profile_completed': profileCompleted,
    };
  }
}

// Removed Tokens class — no longer needed, API returns a flat token_balance int

class Categories {
  int? id;
  String? name;
  String? subtitle;
  String? description;
  String? icon;
  String? label;
  int? tokenCost;
  bool? isFreeAvailable;    // ← was isFreeDaily / is_free_daily
  bool? userCanAfford;

  Categories({
    this.id,
    this.name,
    this.subtitle,
    this.description,
    this.icon,
    this.label,
    this.tokenCost,
    this.isFreeAvailable,
    this.userCanAfford,
  });

  Categories.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    subtitle = json['subtitle'];
    description = json['description'];
    icon = json['icon'];
    label = json['label'];
    tokenCost = json['token_cost'];
    isFreeAvailable = json['is_free_available'];  // ← was is_free_daily
    userCanAfford = json['user_can_afford'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'subtitle': subtitle,
      'description': description,
      'icon': icon,
      'label': label,
      'token_cost': tokenCost,
      'is_free_available': isFreeAvailable,
      'user_can_afford': userCanAfford,
    };
  }
}
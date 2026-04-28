class ProfileModel {
  int? status;
  Profile? profile;

  ProfileModel({
    this.status,
    this.profile,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      status: json['status'],
      profile: json['profile'] != null
          ? Profile.fromJson(json['profile'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'profile': profile?.toJson(),
    };
  }
}

class Profile {
  String? email;
  String? fullName;
  String? dateOfBirth;
  String? zodiacSign;
  String? gender;
  String? relationshipStatus;
  AdditionalFields? additionalFields;
  bool? profileCompleted;
  String? createdAt;
  String? profilePicture;

  Profile({
    this.email,
    this.fullName,
    this.dateOfBirth,
    this.zodiacSign,
    this.gender,
    this.relationshipStatus,
    this.additionalFields,
    this.profileCompleted,
    this.createdAt,
    this.profilePicture,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      email: json['email'],
      fullName: json['full_name'],
      dateOfBirth: json['date_of_birth'],
      zodiacSign: json['zodiac_sign'],
      gender: json['gender'],
      relationshipStatus: json['relationship_status'],
      additionalFields: json['additional_fields'] != null
          ? AdditionalFields.fromJson(json['additional_fields'])
          : null,
      profileCompleted: json['profile_completed'],
      createdAt: json['created_at'],
      profilePicture: json['profile_picture'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'full_name': fullName,
      'date_of_birth': dateOfBirth,
      'zodiac_sign': zodiacSign,
      'gender': gender,
      'relationship_status': relationshipStatus,
      'additional_fields': additionalFields?.toJson(),
      'profile_completed': profileCompleted,
      'created_at': createdAt,
      'profile_picture': profilePicture,
    };
  }
}

class AdditionalFields {
  Map<String, dynamic>? fields;

  AdditionalFields({this.fields});

  factory AdditionalFields.fromJson(Map<String, dynamic> json) {
    return AdditionalFields(fields: json);
  }

  Map<String, dynamic> toJson() {
    return fields ?? {};
  }
}
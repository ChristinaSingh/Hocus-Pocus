class UpdateSettingsModel {
  final int? status;
  final String? message;

  UpdateSettingsModel({this.status, this.message});

  factory UpdateSettingsModel.fromJson(Map<String, dynamic> json) {
    return UpdateSettingsModel(
      status: json['status'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'message': message,
  };
}
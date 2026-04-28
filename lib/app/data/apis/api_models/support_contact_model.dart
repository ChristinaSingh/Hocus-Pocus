class SupportContactModel {
  final int? status;
  final String? message;

  SupportContactModel({this.status, this.message});

  factory SupportContactModel.fromJson(Map<String, dynamic> json) {
    return SupportContactModel(
      status: json['status'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
    };
  }
}
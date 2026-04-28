class UpdateProfileModel {
  int? status;
  String? message;

  UpdateProfileModel({this.status, this.message});

  UpdateProfileModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
    };
  }
}
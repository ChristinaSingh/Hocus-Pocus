class PasswordResetOtpModel {
  int? status;
  String? message;

  PasswordResetOtpModel({this.status, this.message});

  PasswordResetOtpModel.fromJson(Map<String, dynamic> json) {
    status = json['Status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Status'] = status;
    data['message'] = message;
    return data;
  }
}

class VerifyPasswordOtpModel {
  int? status;
  String? message;

  VerifyPasswordOtpModel({this.status, this.message});

  VerifyPasswordOtpModel.fromJson(Map<String, dynamic> json) {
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

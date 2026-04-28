class VerifySignupOtpModel {
  int? status;
  String? message;
  String? accessToken;
  String? tokenType;

  VerifySignupOtpModel({
    this.status,
    this.message,
    this.accessToken,
    this.tokenType,
  });

  VerifySignupOtpModel.fromJson(Map<String, dynamic> json) {
    status = json['Status'];
    message = json['message'];
    accessToken = json['access_token'];
    tokenType = json['token_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Status'] = status;
    data['message'] = message;
    data['access_token'] = accessToken;
    data['token_type'] = tokenType;
    return data;
  }
}

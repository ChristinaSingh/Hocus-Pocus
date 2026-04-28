class PrivacyPolicyModel {
  int? status;
  String? title;
  String? content;

  PrivacyPolicyModel({this.status, this.title, this.content});

  PrivacyPolicyModel.fromJson(Map<String, dynamic> json) {
    status = json['Status'];
    title = json['title'];
    content = json['content'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Status'] = status;
    data['title'] = title;
    data['content'] = content;
    return data;
  }
}

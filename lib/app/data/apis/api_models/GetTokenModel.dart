class TokenGetModel {
  int? status;
  int? tokens;

  TokenGetModel({this.status, this.tokens});

  TokenGetModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    tokens = json['tokens'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['tokens'] = tokens;
    return data;
  }
}

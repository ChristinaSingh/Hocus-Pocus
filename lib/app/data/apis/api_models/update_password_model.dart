class UpdatePasswordModel {
  int? status;
  String? message;

  UpdatePasswordModel({this.status, this.message});

  UpdatePasswordModel.fromJson(Map<String, dynamic> json) {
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

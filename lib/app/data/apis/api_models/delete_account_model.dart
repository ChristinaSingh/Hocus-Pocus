// lib/app/data/apis/api_models/delete_account_model.dart

class DeleteAccountModel {
  final int? status;
  final String? message;

  DeleteAccountModel({this.status, this.message});

  factory DeleteAccountModel.fromJson(Map<String, dynamic> json) {
    return DeleteAccountModel(
      status: json['status'] as int?,
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'message': message,
  };
}
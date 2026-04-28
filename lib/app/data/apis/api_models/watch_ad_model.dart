/// Response model for POST /tokens/watch-ad
///
/// Example response:
/// {
///   "status": 1,
///   "message": "You earned 10 tokens!",
///   "tokens_added": 10,
///   "new_balance": 30
/// }
class WatchAdModel {
  final int?    status;
  final String? message;
  final int?    tokensAdded;
  final int?    newBalance;

  WatchAdModel({
    this.status,
    this.message,
    this.tokensAdded,
    this.newBalance,
  });

  factory WatchAdModel.fromJson(Map<String, dynamic> json) {
    return WatchAdModel(
      status:      json['status'],
      message:     json['message'],
      tokensAdded: json['tokens_added'],
      newBalance:  json['new_balance'],
    );
  }

  Map<String, dynamic> toJson() => {
    'status':       status,
    'message':      message,
    'tokens_added': tokensAdded,
    'new_balance':  newBalance,
  };
}
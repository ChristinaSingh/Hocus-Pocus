// ── Token Store Model ──────────────────────────────────────────────────────────
class TokenStoreModel {
  int? status;
  CurrentBalance? currentBalance;
  List<TokenPackage>? buyTokens;
  String? note;

  TokenStoreModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    note = json['note'];
    if (json['current_balance'] != null) {
      currentBalance = CurrentBalance.fromJson(json['current_balance']);
    }
    if (json['buy_tokens'] != null) {
      buyTokens = (json['buy_tokens'] as List)
          .map((e) => TokenPackage.fromJson(e))
          .toList();
    }
  }
}

class CurrentBalance {
  int? tokens;
  String? expiresAt;
  bool? isExpired;

  CurrentBalance.fromJson(Map<String, dynamic> json) {
    tokens = json['tokens'];
    expiresAt = json['expires_at'];
    isExpired = json['is_expired'];
  }
}

class TokenPackage {
  int? id; // ✅ was String? — API returns int
  String? name;
  int? tokens;
  double? price;
  String? currency;
  bool? popular;

  TokenPackage.fromJson(Map<String, dynamic> json) {
    id = json['id']; // now correctly parsed as int
    name = json['name'];
    tokens = json['tokens'];
    price = (json['price'] as num?)?.toDouble();
    currency = json['currency'] ?? 'USD';
    popular = json['popular'] ?? false;
  }
}

// ── Purchase Intent Model ──────────────────────────────────────────────────────
class TokenPurchaseModel {
  int? status;
  String? clientSecret;
  String? paymentIntentId;
  int? amount;
  String? currency;
  String? amountDisplay;
  int? tokens;
  String? message;

  TokenPurchaseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    clientSecret = json['client_secret'];
    paymentIntentId = json['payment_intent_id'];
    amount = json['amount'];
    currency = json['currency'];
    amountDisplay = json['amount_display'];
    tokens = json['tokens'];
    message = json['message'];
  }
}

// ── Complete Payment Model ─────────────────────────────────────────────────────
class CompletePaymentModel {
  int? status;
  String? message;
  String? paymentStatus;
  bool? needsAction;

  CompletePaymentModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    paymentStatus = json['payment_status'];
    needsAction = json['needs_action'];
  }
}

// ── Balance Model ──────────────────────────────────────────────────────────────
class TokenBalanceModel {
  int? status;
  int? tokens;
  String? expiresAt;
  bool? isExpired;

  TokenBalanceModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    tokens = json['tokens'];
    expiresAt = json['expires_at'];
    isExpired = json['is_expired'];
  }
}

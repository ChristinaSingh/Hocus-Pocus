// api_url_constants.dart

class ApiUrlConstants {
  static const String baseUrl = 'https://api.hocuspocusapp.com/api';
  static const String baseUrlForGetMethodParams = 'api.hocuspocusapp.com';

  // Auth
  static const String endPointOfUserSignup = '$baseUrl/auth/signup';
  static const String endPointOfOtpVerify = '$baseUrl/auth/verify-signup';
  static const String endPointOfOtpPasswordResend = '$baseUrl/auth/request-reset-otp';
  static const String endPointOfOtpPasswordVerify = '$baseUrl/auth/verify-reset-otp';
  static const String endPointOfLogin = '$baseUrl/auth/login';
  static const String endPointOfUpdatePassword = '$baseUrl/auth/update-password';

  // Profile
  static const String endPointOfProfile = '$baseUrl/profile';
  static const String endPointOfUpdateProfile = '$baseUrl/profile/update';
  static const String endPointOfUpdateProfileUpdate = '$baseUrl/profile';
  static const String endPointOfUploadProfilePicture = '$baseUrl/profile/upload-picture';

  // Settings
  static const String endPointOfSettings = '$baseUrl/settings/';
  static const String endPointOfSettingsUpdate = '$baseUrl/settings/update';
  static const String endPointOfNotifications = '$baseUrl/settings/notifications';
  static const String endPointOfNotificationsUnreadCount = '$baseUrl/settings/notifications/unread-count';

  // Tokens
  static const String endPointOfTokens = '$baseUrl/tokens';

  // Home
  static const String endPointOfHome = '$baseUrl/home';

  // Categories — append /{categoryId}
  static const String endPointOfCategory = '$baseUrl/categories';

  // Tarot Deck — append /{categoryId}
  static const String endPointOfTarotDeck = '$baseUrl/tarot/deck';

  // Tarot Reading — POST
  static const String endPointOfTarotReading = '$baseUrl/tarot-reading';
  static const String endPointOfKatrinaDeck = '$baseUrl/katina/deck';
  static const String endPointOfKatrinaDeckFortune = '$baseUrl/katina-fortune';
  static const String endPointOfCoffeeReading = '$baseUrl/coffee-reading';

  static const String endPointOfTokenStore           = '$baseUrl/tokens/store';
  static const String endPointOfTokenPurchase        = '$baseUrl/tokens/purchase';
  static const String endPointOfCompletePaymentIntent = '$baseUrl/tokens/complete-payment-intent';
  static const String endPointOfTokenBalance         = '$baseUrl/tokens/balance';
  static const String endPointOfWatchAd       = '$baseUrl/tokens/watch-ad';
// Add inside your ApiUrlConstants class
  static const String endPointOfDeleteAccount = '/auth/delete-account';
  // History
  static const String endPointOfReadings = '$baseUrl/readings';
  // Reading detail — append /{id}
  static const String endPointOfReadingDetail = '$baseUrl/readings';
  // Image base URL
  static const String imageBaseUrl = 'https://api.hocuspocusapp.com';
}
import 'package:get_storage/get_storage.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();

  factory StorageService() => _instance;

  StorageService._internal();

  final _box = GetStorage();

  static const String _keyToken = 'access_token';
  static const String _keyEmail = 'saved_email';
  static const String _keyPassword = 'saved_password';
  static const String _keyRememberMe = 'remember_me';

  // ─── Token ─────────────────────────────────────────────────────────────────

  void saveToken(String token) => _box.write(_keyToken, token);

  String? getToken() => _box.read<String>(_keyToken);

  void clearToken() => _box.remove(_keyToken);

  bool get hasToken => getToken() != null && getToken()!.isNotEmpty;

  // ─── Remember Me credentials ───────────────────────────────────────────────

  void saveCredentials({required String email, required String password}) {
    _box.write(_keyEmail, email);
    _box.write(_keyPassword, password);
    _box.write(_keyRememberMe, true);
  }

  void clearCredentials() {
    _box.remove(_keyEmail);
    _box.remove(_keyPassword);
    _box.write(_keyRememberMe, false);
  }

  String get savedEmail => _box.read<String>(_keyEmail) ?? '';

  String get savedPassword => _box.read<String>(_keyPassword) ?? '';

  bool get rememberMe => _box.read<bool>(_keyRememberMe) ?? false;

  // ─── Full logout — clears everything ───────────────────────────────────────
  void clearAll() => _box.erase();
}

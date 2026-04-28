import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../data/apis/api_methods/storage_service.dart';
import '../../../data/constants/string_constants.dart';

class LanguageController extends GetxController {
  final StorageService _storage = StorageService();
  final GetStorage _box = GetStorage();
  final Dio _dio = Dio();

  static const String _baseUrl = 'https://api.hocuspocusapp.com/api';
  static const String _storageKey = 'app_language'; // persisted key

  RxString selectedCode = 'tr'.obs; // mirrors current locale
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Always mirror whatever locale is currently active
    selectedCode.value = switch (Get.locale?.languageCode) {
      'tr' => 'tr',
      'hi' => 'hi',
      _ => 'en',
    };
  }

  Future<void> selectLanguage(String code) async {
    if (selectedCode.value == code || isLoading.value) return;

    final String previousCode = selectedCode.value;

    // ── 1. Optimistic UI update ───────────────────────────
    selectedCode.value = code;
    _applyLocale(code);
    _persist(code); // save immediately so it survives restart

    // ── 2. Sync with server (only when logged in) ─────────
    isLoading.value = true;
    try {
      final token = _storage.getToken();
      if (token == null || token.isEmpty) return; // guest → local only

      final response = await _dio.post(
        '$_baseUrl/settings/language/update',
        data: {'language': code},
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
          headers: {
            'accept': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );

      final data = response.data as Map<String, dynamic>;
      if (data['status'] != 1) {
        _revert(previousCode);
        _showError(data['message'] ?? StringConstants.somethingWentWrong.tr);
      }
    } on DioException catch (e) {
      _revert(previousCode);
      _showError(
        e.response?.data?['message'] ??
            e.message ??
            StringConstants.somethingWentWrong.tr,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ── Helpers ───────────────────────────────────────────────

  /// Writes locale code to GetStorage so main.dart can restore it
  void _persist(String code) => _box.write(_storageKey, code);

  void _applyLocale(String code) {
    if (code == 'tr') {
      Get.updateLocale(const Locale('tr', 'TR'));
    } else if (code == 'hi') {
      Get.updateLocale(const Locale('hi', 'IN'));
    } else {
      Get.updateLocale(const Locale('en', 'US'));
    }
  }

  void _revert(String previousCode) {
    selectedCode.value = previousCode;
    _persist(previousCode);
    _applyLocale(previousCode);
  }

  void _showError(String msg) {
    Get.snackbar(
      StringConstants.error.tr,
      msg,
      backgroundColor: const Color(0xffFF383C).withValues(alpha: 0.1),
      colorText: const Color(0xffFF383C),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
    );
  }

  // ── Convenience getters ───────────────────────────────────
  String get selectedLanguageDisplay => switch (selectedCode.value) {
    'tr' => 'Türkçe',
    'hi' => 'हिन्दी',
    _ => 'English',
  };

  bool get isEnglish => selectedCode.value == 'en';
  bool get isTurkish => selectedCode.value == 'tr';
  bool get isHindi => selectedCode.value == 'hi';

  /// Static helper — called from main.dart before runApp
  static Locale savedLocale() {
    final code = GetStorage().read<String>('app_language');
    if (code == 'hi') return const Locale('hi', 'IN');
    if (code == 'en') return const Locale('en', 'US');
    return const Locale('tr', 'TR'); // default Turkish
  }
}

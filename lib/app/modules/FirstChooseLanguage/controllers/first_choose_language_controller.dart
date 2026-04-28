import 'dart:ui';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../routes/app_pages.dart';

class FirstChooseLanguageController extends GetxController {
  final List<Map<String, String>> allLanguages = [
    {'code': 'en', 'flag': 'US', 'name': 'English', 'native': 'English'},
    {'code': 'tr', 'flag': 'TR', 'name': 'Türkçe', 'native': 'Turkish'},
    {'code': 'hi', 'flag': 'IN', 'name': 'हिन्दी', 'native': 'Hindi'},
  ];

  RxList<Map<String, String>> filteredLanguages = <Map<String, String>>[].obs;
  RxString selectedCode = 'en'.obs; // default EN
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    filteredLanguages.assignAll(allLanguages);
    _restoreSavedLanguage();
  }

  /// Restore previously saved language (if user opened app again)
  Future<void> _restoreSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('app_language') ?? 'en';
    selectedCode.value = saved;
    _applyLocale(saved);
  }

  void onSearchChanged(String query) {
    if (query.isEmpty) {
      filteredLanguages.assignAll(allLanguages);
    } else {
      filteredLanguages.assignAll(
        allLanguages.where(
          (lang) =>
              lang['name']!.toLowerCase().contains(query.toLowerCase()) ||
              lang['native']!.toLowerCase().contains(query.toLowerCase()),
        ),
      );
    }
  }

  /// Select + immediately apply locale so UI updates in real-time
  void selectLanguage(String code) {
    selectedCode.value = code;
    _applyLocale(code);
  }

  void _applyLocale(String code) {
    if (code == 'tr') {
      Get.updateLocale(const Locale('tr', 'TR'));
    } else if (code == 'hi') {
      Get.updateLocale(const Locale('hi', 'IN'));
    } else {
      Get.updateLocale(const Locale('en', 'US'));
    }
  }

  Future<void> onContinue() async {
    isLoading.value = true;

    // Save selection locally — API call happens after login when token exists
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('app_language', selectedCode.value);

    isLoading.value = false;
    Get.offAllNamed(Routes.WELCOME); // or Routes.WELCOME — your next screen
  }
}

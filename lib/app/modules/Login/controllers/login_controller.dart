import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:hocus_pocus/app/routes/app_pages.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../data/apis/api_methods/auth_service.dart';
import '../../../data/apis/api_methods/storage_service.dart';
import '../../../data/constants/string_constants.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final count = 0.obs;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final emailFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();
  String? deviceToken;
  // Observable states
  final isPasswordVisible = false.obs;
  final rememberMe = false.obs;
  final isLoading = false.obs;
  final isEmailFocused = false.obs;
  final isPasswordFocused = false.obs;
  // Developer panel
  final showDevPanel = false.obs;
  final fcmTokenController = TextEditingController();
  final isFcmTokenCopied = false.obs;
  // Services
  final _authService = AuthService();
  final _storageService = StorageService();

  @override
  void onInit() {
    super.onInit();
    getDeviceToken();

    // Restore saved credentials if Remember Me was on
    if (_storageService.rememberMe) {
      emailController.text = _storageService.savedEmail;
      passwordController.text = _storageService.savedPassword;
      rememberMe.value = true;
    }

    emailFocusNode.addListener(() {
      isEmailFocused.value = emailFocusNode.hasFocus;
    });

    passwordFocusNode.addListener(() {
      isPasswordFocused.value = passwordFocusNode.hasFocus;
    });
  }

  Future<void> getDeviceToken() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    try {
      if (GetPlatform.isAndroid) {
        deviceToken = await messaging.getToken();
        print('Android Device Token: $deviceToken');

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('device_token', deviceToken ?? '');

        fcmTokenController.text = deviceToken ?? 'Token not available';

        increment();
      } else if (GetPlatform.isIOS) {
        String? apnsToken;
        while (apnsToken == null) {
          apnsToken = await messaging.getAPNSToken();
          if (apnsToken == null) {
            await Future.delayed(const Duration(seconds: 1));
          }
        }
        print("APNS Token: $apnsToken");
        deviceToken = await messaging.getToken();
        print("iOS Firebase Token: $deviceToken");

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('device_token', deviceToken ?? '');

        fcmTokenController.text = deviceToken ?? 'Token not available';

        increment();
      }
    } catch (e) {
      print("Error getting device token: $e");
      fcmTokenController.text = 'Error: $e';
    }
  }

  void toggleDevPanel() {
    showDevPanel.value = !showDevPanel.value;
  }

  Future<void> copyFcmToken() async {
    if (deviceToken != null && deviceToken!.isNotEmpty) {
      await Clipboard.setData(ClipboardData(text: deviceToken!));
      isFcmTokenCopied.value = true;

      Get.snackbar(
        '🔑 Developer',
        'FCM Token copied to clipboard!',
        backgroundColor: Colors.blueGrey.shade800,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
        icon: const Icon(Icons.copy, color: Colors.white),
      );

      await Future.delayed(const Duration(seconds: 2));
      isFcmTokenCopied.value = false;
    } else {
      Get.snackbar(
        '⚠️ Developer',
        'FCM Token is not available yet.',
        backgroundColor: Colors.orange.shade700,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
        icon: const Icon(Icons.warning_amber_rounded, color: Colors.white),
      );
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    fcmTokenController.dispose();
    super.onClose();
  }

  // ─── Validators ────────────────────────────────────────────────────────────

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return StringConstants.pleaseEnterEmail.tr;
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return StringConstants.pleaseEnterValidEmail.tr;
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return StringConstants.pleaseEnterPassword.tr;
    }
    if (value.length < 6) {
      return StringConstants.passwordMinLength.tr;
    }
    return null;
  }

  // ─── Toggles ───────────────────────────────────────────────────────────────

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleRememberMe() {
    rememberMe.value = !rememberMe.value;
  }

  // ─── Login ─────────────────────────────────────────────────────────────────

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    try {
      final result = await _authService.login(
        email: emailController.text.trim(),
        password: passwordController.text,
        fcmToken: deviceToken ?? '',
      );

      print("Login result: $result");
      print("Login result: $deviceToken");

      // Save token to storage
      _storageService.saveToken(result.accessToken ?? '');

      // Handle Remember Me
      if (rememberMe.value) {
        _storageService.saveCredentials(
          email: emailController.text.trim(),
          password: passwordController.text,
        );
      } else {
        _storageService.clearCredentials();
      }

      _showSuccessSnackbar(
        StringConstants.welcomeBack.tr,
        StringConstants.loginSuccessful.tr,
      );

      await _syncLanguageWithServer(result.accessToken ?? '');

      // Navigate to main screen
      Get.offAllNamed(Routes.NAV_BAR);
    } catch (e) {
      print("Login error: $e");
      _showErrorSnackbar(
        StringConstants.error.tr,
        e.toString().replaceFirst('Exception: ', ''),
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ─── Navigation ────────────────────────────────────────────────────────────

  void forgotPassword() => Get.toNamed(Routes.PASSWORD_RESET);

  void continueWithGoogle() {
    // TODO: implement Google sign-in
  }

  void navigateToSignUp() => Get.toNamed(Routes.SIGN_UP);

  // ─── Snackbars ─────────────────────────────────────────────────────────────

  void _showSuccessSnackbar(String title, String message) {
    Get.snackbar(
      title,
      message,
      backgroundColor: Colors.green.shade100,
      colorText: Colors.green.shade900,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
      icon: const Icon(Icons.check_circle_outline, color: Colors.green),
    );
  }

  void _showErrorSnackbar(String title, String message) {
    Get.snackbar(
      title,
      message,
      backgroundColor: Colors.red.shade100,
      colorText: Colors.red.shade900,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
      icon: const Icon(Icons.error_outline, color: Colors.red),
    );
  }

  Future<void> _syncLanguageWithServer(String token) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final langCode = prefs.getString('app_language') ?? 'en';

      final dio = Dio();
      await dio.post(
        'https://api.hocuspocusapp.com/api/settings/language/update',
        data: {'language': langCode},
        options: Options(
          contentType: Headers.formUrlEncodedContentType,
          headers: {
            'accept': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );
    } catch (e) {
      print('Language sync failed: $e');
    }
  }

  void increment() => count.value++;
}

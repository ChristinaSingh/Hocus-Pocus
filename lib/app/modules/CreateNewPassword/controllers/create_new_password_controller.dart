import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hocus_pocus/app/routes/app_pages.dart';

import '../../../data/apis/api_methods/auth_service.dart';
import '../../../data/constants/string_constants.dart';

class CreateNewPasswordController extends GetxController {
  final formKey = GlobalKey<FormState>();

  // Text editing controllers
  final passwordController = TextEditingController();
  final conPasswordController = TextEditingController();

  // Focus nodes
  final passwordFocusNode = FocusNode();
  final conPasswordFocusNode = FocusNode();

  // Observable states
  final isPasswordVisible = false.obs;
  final isConPasswordVisible = false.obs;
  final isPasswordFocused = false.obs;
  final isConPasswordFocused = false.obs;
  final isLoading = false.obs;
  final count = 0.obs;

  // Service
  final _authService = AuthService();

  // Email passed from OTP verify screen
  late final String email;

  @override
  void onInit() {
    super.onInit();

    // Read email from arguments passed by VerifyAccountController
    final args = Get.arguments;
    if (args != null && args is Map) {
      email = args['email'] ?? '';
    } else {
      email = '';
    }

    passwordFocusNode.addListener(() {
      isPasswordFocused.value = passwordFocusNode.hasFocus;
    });

    conPasswordFocusNode.addListener(() {
      isConPasswordFocused.value = conPasswordFocusNode.hasFocus;
    });
  }

  @override
  void onClose() {
    passwordController.dispose();
    conPasswordController.dispose();
    passwordFocusNode.dispose();
    conPasswordFocusNode.dispose();
    super.onClose();
  }

  // ─── Toggles ───────────────────────────────────────────────────────────────

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void togglePasswordVisibilityConfirm() {
    isConPasswordVisible.value = !isConPasswordVisible.value;
  }

  // ─── Validators ────────────────────────────────────────────────────────────

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return StringConstants.pleaseEnterPassword.tr;
    }
    if (value.length < 8) {
      return StringConstants.passwordMinLength8.tr;
    }
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return StringConstants.pleaseConfirmPassword.tr;
    }
    if (value != passwordController.text) {
      return StringConstants.passwordsDoNotMatch.tr;
    }
    return null;
  }

  // ─── Update Password ───────────────────────────────────────────────────────

  Future<void> sendResetEmail() async {
    if (!formKey.currentState!.validate()) return;

    // Extra passwords match check
    if (passwordController.text != conPasswordController.text) {
      _showErrorSnackbar(
        StringConstants.mismatch.tr,
        StringConstants.passwordsDoNotMatch.tr,
      );
      return;
    }

    if (email.isEmpty) {
      _showErrorSnackbar(
        StringConstants.error.tr,
        StringConstants.emailNotFoundRestart.tr,
      );
      return;
    }

    isLoading.value = true;
    try {
      final result = await _authService.updatePassword(
        email: email,
        newPassword: passwordController.text,
      );

      if (result.status == 1) {
        _showSuccessSnackbar(
          StringConstants.passwordUpdated.tr,
          result.message ?? StringConstants.passwordUpdatedSuccessfully.tr,
        );

        // Clear all routes and go to Login
        Get.offAllNamed(Routes.LOGIN);
      } else {
        _showErrorSnackbar(
          StringConstants.updateFailed.tr,
          result.message ?? StringConstants.somethingWentWrong.tr,
        );
      }
    } catch (e) {
      _showErrorSnackbar(
        StringConstants.error.tr,
        e.toString().replaceFirst('Exception: ', ''),
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ─── Navigation ────────────────────────────────────────────────────────────

  void goBack() => Get.back();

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

  void increment() => count.value++;
}
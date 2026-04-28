import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hocus_pocus/app/routes/app_pages.dart';

import '../../../data/apis/api_methods/auth_service.dart';
import '../../../data/constants/string_constants.dart';

class PasswordResetController extends GetxController {
  final formKey = GlobalKey<FormState>();

  // Text editing controller
  final emailController = TextEditingController();

  // Focus node
  final emailFocusNode = FocusNode();

  // Observable states
  final isEmailFocused = false.obs;
  final isLoading = false.obs;
  final count = 0.obs;

  // Service
  final _authService = AuthService();

  @override
  void onInit() {
    super.onInit();
    emailFocusNode.addListener(() {
      isEmailFocused.value = emailFocusNode.hasFocus;
    });
  }

  @override
  void onClose() {
    emailController.dispose();
    emailFocusNode.dispose();
    super.onClose();
  }

  // ─── Validator ─────────────────────────────────────────────────────────────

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

  // ─── Send Reset OTP ────────────────────────────────────────────────────────

  Future<void> sendResetEmail() async {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    try {
      final result = await _authService.requestResetOtp(
        email: emailController.text.trim(),
      );

      if (result.status == 1) {
        _showSuccessSnackbar(
          StringConstants.otpSent.tr,
          result.message ?? StringConstants.otpSentToEmail.tr,
        );

        // Navigate to OTP verify screen, passing email
        Get.toNamed(
          Routes.VERIFY_ACCOUNT,
          arguments: {
            'email': emailController.text.trim(),
            'flow': 'password_reset',
          },
        );
      } else {
        _showErrorSnackbar(
          StringConstants.requestFailed.tr,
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
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hocus_pocus/app/routes/app_pages.dart';

import '../../../data/apis/api_methods/auth_service.dart';
import '../../../data/constants/string_constants.dart';

class VerifyAccountController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final TextEditingController pin = TextEditingController();

  // Service
  final _authService = AuthService();

  // Observable states
  final isLoading = false.obs;
  final count = 0.obs;

  // Arguments from previous screen
  late final String email;
  late final String flow; // 'signup' or 'password_reset'

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args != null && args is Map) {
      email = args['email'] ?? '';
      flow = args['flow'] ?? 'signup';
    } else {
      email = '';
      flow = 'signup';
    }
  }

  @override
  void onClose() {
    pin.dispose();
    super.onClose();
  }

  // ─── Verify OTP ────────────────────────────────────────────────────────────

  Future<void> sendResetEmail() async {
    final otp = pin.text.trim();

    if (otp.isEmpty || otp.length < 4) {
      _showErrorSnackbar(
        StringConstants.invalidOtp.tr,
        StringConstants.pleaseEnterCompleteOtp.tr,
      );
      return;
    }

    isLoading.value = true;
    try {
      if (flow == 'password_reset') {
        await _handlePasswordResetOtp(otp);
      } else {
        await _handleSignupOtp(otp);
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

  // Signup OTP verification
  Future<void> _handleSignupOtp(String otp) async {
    final result = await _authService.verifySignupOtp(
      email: email,
      otp: otp,
    );

    // Check access_token instead of status
    if (result.accessToken != null && result.accessToken!.isNotEmpty) {
      // TODO: Save the token to storage (GetStorage / SharedPreferences)
      // e.g. storage.write('access_token', result.accessToken);

      _showSuccessSnackbar(
        StringConstants.verified.tr,
        StringConstants.accountVerifiedSuccessfully.tr,
      );
      Get.offAllNamed(Routes.LOGIN);
    } else {
      _showErrorSnackbar(
        StringConstants.verificationFailed.tr,
        result.message ?? StringConstants.invalidOtpTryAgain.tr,
      );
    }
  }

  // Password reset OTP verification
  Future<void> _handlePasswordResetOtp(String otp) async {
    final result = await _authService.verifyResetOtp(
      email: email,
      otp: otp,
    );

    if (result.status == 1) {
      _showSuccessSnackbar(
        StringConstants.otpVerified.tr,
        result.message ?? StringConstants.otpVerifiedMessage.tr,
      );

      // Navigate to Create New Password, pass email for final step
      Get.toNamed(
        Routes.CREATE_NEW_PASSWORD,
        arguments: {'email': email},
      );
    } else {
      _showErrorSnackbar(
        StringConstants.verificationFailed.tr,
        result.message ?? StringConstants.invalidOtpTryAgain.tr,
      );
    }
  }

  // ─── Resend OTP ────────────────────────────────────────────────────────────

  Future<void> resendOtp() async {
    if (email.isEmpty) {
      _showErrorSnackbar(
        StringConstants.emailNotFound.tr,
        StringConstants.emailNotFoundMessage.tr,
      );
      return;
    }

    isLoading.value = true;
    try {
      if (flow == 'password_reset') {
        await _authService.requestResetOtp(email: email);
      } else {
        // Call your resend signup OTP endpoint here if available
        await Future.delayed(const Duration(seconds: 1));
      }
      _showSuccessSnackbar(
        StringConstants.otpSent.tr,
        '${StringConstants.newOtpSentTo.tr} $email',
      );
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
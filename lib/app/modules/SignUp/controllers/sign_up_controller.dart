import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../data/apis/api_methods/auth_service.dart';
import '../../../data/constants/string_constants.dart';
import '../../../routes/app_pages.dart';

class SignUpController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final count = 0.obs;

  final _authService = AuthService();

  String countryCode = 'TR';
  String countryCodeShow = '+90';

  // Text editing controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  // Focus nodes
  final nameFocusNode = FocusNode();
  final emailFocusNode = FocusNode();
  final phoneFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();

  // Observable states
  final isPasswordVisible = false.obs;
  final agreeToTerms = false.obs;
  final isLoading = false.obs;

  // Gender & Country Code
  final selectedGender = ''.obs;
  final selectedCountryCode = '+1'.obs;

  // Gender options keys for translation
  final List<String> genderOptionKeys = [
    StringConstants.male,
    StringConstants.female,
    StringConstants.other,
  ];

  final List<String> countryCodes = ['+1', '+44', '+91', '+61', '+971'];

  @override
  void onInit() {
    super.onInit();
    nameFocusNode.addListener(() => count.value++);
    emailFocusNode.addListener(() => count.value++);
    phoneFocusNode.addListener(() => count.value++);
    passwordFocusNode.addListener(() => count.value++);
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    nameFocusNode.dispose();
    emailFocusNode.dispose();
    phoneFocusNode.dispose();
    passwordFocusNode.dispose();
    super.onClose();
  }

  void clickOnCountryField({required BuildContext context}) {
    return showCountryPicker(
      context: context,
      showPhoneCode: true,
      searchAutofocus: true,
      countryListTheme: CountryListThemeData(
        textStyle: Theme.of(context).textTheme.headlineSmall?.copyWith(fontSize: 14.px),
      ),
      onSelect: (Country country) {
        countryCode = country.countryCode;
        countryCodeShow = "+${country.phoneCode}";
        print("Selected country: ${country.displayName} (${country.countryCode}) +${country.phoneCode}");
        print("Selected countryCodeShow : $countryCodeShow");
        increment();
      },
    );
  }

  // ─── Validators ────────────────────────────────────────────────────────────

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return StringConstants.pleaseEnterName.tr;
    }
    if (value.trim().length < 2) {
      return StringConstants.nameMinLength.tr;
    }
    return null;
  }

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

  String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return StringConstants.pleaseEnterPhone.tr;
    }
    if (value.length < 10) {
      return StringConstants.pleaseEnterValidPhone.tr;
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return StringConstants.pleaseEnterPassword.tr;
    }
    if (value.length < 8) {
      return StringConstants.passwordMinLength8.tr;
    }
    return null;
  }

  // ─── Toggles ───────────────────────────────────────────────────────────────

  void togglePasswordVisibility() =>
      isPasswordVisible.value = !isPasswordVisible.value;

  void toggleTermsAgreement() => agreeToTerms.value = !agreeToTerms.value;

  void selectGender(String genderKey) => selectedGender.value = genderKey;

  void selectCountryCode(String code) => selectedCountryCode.value = code;

  // ─── Get Gender Value for API ───────────────────────────────────────────────
  String getGenderValueForApi() {
    if (selectedGender.value == StringConstants.male) return 'Male';
    if (selectedGender.value == StringConstants.female) return 'Female';
    if (selectedGender.value == StringConstants.other) return 'Other';
    return '';
  }

  // ─── Sign Up ───────────────────────────────────────────────────────────────

  Future<void> signUp() async {
    if (!agreeToTerms.value) {
      _showErrorSnackbar(
        StringConstants.termsRequired.tr,
        StringConstants.pleaseAgreeTerms.tr,
      );
      return;
    }

    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    try {
      final result = await _authService.signUp(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        password: passwordController.text,
        countryCode: selectedCountryCode.value,
        gender: getGenderValueForApi(),
      );

      if (result.status == 1) {
        _showSuccessSnackbar(
          StringConstants.success.tr,
          result.message ?? StringConstants.signupSuccessful.tr,
        );
        await Future.delayed(const Duration(milliseconds: 600));
        Get.toNamed(
          Routes.VERIFY_ACCOUNT,
          arguments: {'email': emailController.text.trim(), 'flow': 'signup'},
        );
      } else {
        _showErrorSnackbar(
          StringConstants.signupFailed.tr,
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

  void navigateToLogin() => Get.back();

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
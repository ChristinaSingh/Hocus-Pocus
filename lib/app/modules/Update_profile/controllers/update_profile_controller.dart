import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../data/apis/api_methods/auth_service.dart';
import '../../../data/constants/string_constants.dart';

class UpdateProfileController extends GetxController {
  final AuthService _authService = AuthService();

  final formKey = GlobalKey<FormState>();
  final fullNameController = TextEditingController();

  // Observables
  final selectedDate = Rxn<DateTime>();
  final isLoading = false.obs;
  final isProfileFetching = true.obs;
  final selectedGender = ''.obs;
  final selectedRelationshipStatus = ''.obs;

  final selectedImagePath = ''.obs;
  final profilePictureUrl = ''.obs;

  final ImagePicker _picker = ImagePicker();

  // ── Gender Options with translation keys ─────────────────────────────────
  final List<Map<String, String>> genderOptions = [
    {'value': 'male', 'labelKey': StringConstants.genderMale},
    {'value': 'female', 'labelKey': StringConstants.genderFemale},
    {'value': 'other', 'labelKey': StringConstants.genderOther},
  ];

  // ── Relationship Options with translation keys ───────────────────────────
  final List<Map<String, String>> relationshipOptions = [
    {'value': 'single', 'labelKey': StringConstants.single},
    {'value': 'in_relationship', 'labelKey': StringConstants.inRelationship},
    {'value': 'married', 'labelKey': StringConstants.married},
    {'value': 'divorced', 'labelKey': StringConstants.divorced},
    {'value': 'widowed', 'labelKey': StringConstants.widowed},
    {'value': 'complicated', 'labelKey': StringConstants.itsComplicated},
  ];

  // ── Date helpers ───────────────────────────────────────────────────────────

  /// Display format: DD/MM/YYYY
  String get formattedDate {
    if (selectedDate.value == null) return '';
    final d = selectedDate.value!;
    return '${d.day.toString().padLeft(2, '0')}/'
        '${d.month.toString().padLeft(2, '0')}/'
        '${d.year}';
  }

  /// API format: yyyy-MM-dd
  String get apiDate {
    if (selectedDate.value == null) return '';
    final d = selectedDate.value!;
    return '${d.year}-'
        '${d.month.toString().padLeft(2, '0')}-'
        '${d.day.toString().padLeft(2, '0')}';
  }

  /// Zodiac sign derived from DOB (auto — not editable)
  String get zodiacSign {
    if (selectedDate.value == null) return '';
    final d = selectedDate.value!;
    final m = d.month;
    final day = d.day;

    if ((m == 3 && day >= 21) || (m == 4 && day <= 19)) {
      return '♈ ${StringConstants.aries.tr}';
    }
    if ((m == 4 && day >= 20) || (m == 5 && day <= 20)) {
      return '♉ ${StringConstants.taurus.tr}';
    }
    if ((m == 5 && day >= 21) || (m == 6 && day <= 20)) {
      return '♊ ${StringConstants.gemini.tr}';
    }
    if ((m == 6 && day >= 21) || (m == 7 && day <= 22)) {
      return '♋ ${StringConstants.cancer.tr}';
    }
    if ((m == 7 && day >= 23) || (m == 8 && day <= 22)) {
      return '♌ ${StringConstants.leo.tr}';
    }
    if ((m == 8 && day >= 23) || (m == 9 && day <= 22)) {
      return '♍ ${StringConstants.virgo.tr}';
    }
    if ((m == 9 && day >= 23) || (m == 10 && day <= 22)) {
      return '♎ ${StringConstants.libra.tr}';
    }
    if ((m == 10 && day >= 23) || (m == 11 && day <= 21)) {
      return '♏ ${StringConstants.scorpio.tr}';
    }
    if ((m == 11 && day >= 22) || (m == 12 && day <= 21)) {
      return '♐ ${StringConstants.sagittarius.tr}';
    }
    if ((m == 12 && day >= 22) || (m == 1 && day <= 19)) {
      return '♑ ${StringConstants.capricorn.tr}';
    }
    if ((m == 1 && day >= 20) || (m == 2 && day <= 18)) {
      return '♒ ${StringConstants.aquarius.tr}';
    }
    return '♓ ${StringConstants.pisces.tr}';
  }

  String get nameInitial {
    final name = fullNameController.text.trim();
    if (name.isEmpty) return '?';
    return name[0].toUpperCase();
  }

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  @override
  void onClose() {
    fullNameController.dispose();
    super.onClose();
  }

  // ── Fetch existing profile ─────────────────────────────────────────────────
  Future<void> fetchProfile() async {
    try {
      isProfileFetching.value = true;
      final profile = await _authService.getProfile();

      if (profile.profile != null) {
        final d = profile.profile!;
        fullNameController.text = d.fullName ?? '';
        profilePictureUrl.value = d.profilePicture ?? '';

        if (d.dateOfBirth != null && d.dateOfBirth!.isNotEmpty) {
          final parts = d.dateOfBirth!.split('-');
          if (parts.length == 3) {
            selectedDate.value = DateTime(
              int.parse(parts[0]),
              int.parse(parts[1]),
              int.parse(parts[2]),
            );
          }
        }

        if (d.gender != null && d.gender!.isNotEmpty) {
          selectedGender.value = d.gender!.toLowerCase();
        }

        if (d.relationshipStatus != null && d.relationshipStatus!.isNotEmpty) {
          selectedRelationshipStatus.value = d.relationshipStatus!.toLowerCase();
        }
      }
    } catch (_) {
      // silently fail
    } finally {
      isProfileFetching.value = false;
    }
  }

  // ── Image Picker ────────────────────────────────────────────────────────────
  Future<void> pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(source: source);
      if (image != null) {
        selectedImagePath.value = image.path;
      }
    } catch (e) {
      _showErrorSnackbar(
        StringConstants.error.tr,
        '${StringConstants.failedToPickImage.tr}: $e',
      );
    }
  }

  // ── Date picker ────────────────────────────────────────────────────────────
  Future<void> selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate.value ?? DateTime(2000, 1, 1),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xffBD00DA),
              onPrimary: Colors.white,
              onSurface: Color(0xff181C2E),
              surface: Color(0xfffffbed),
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xffBD00DA),
              ),
            ),
            dialogTheme: const DialogThemeData(
              backgroundColor: Color(0xfffffbed),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) selectedDate.value = picked;
  }

  // ── Selectors ──────────────────────────────────────────────────────────────
  void selectGender(String value) => selectedGender.value = value;

  void selectRelationshipStatus(String value) =>
      selectedRelationshipStatus.value = value;

  // ── Snackbars ──────────────────────────────────────────────────────────────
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

  // ── Submit ─────────────────────────────────────────────────────────────────
  Future<void> updateProfile() async {
    if (!formKey.currentState!.validate()) return;

    if (selectedDate.value == null) {
      _showErrorSnackbar(
        StringConstants.required.tr,
        StringConstants.pleaseSelectDob.tr,
      );
      return;
    }

    try {
      isLoading.value = true;

      if (selectedImagePath.value.isNotEmpty) {
        try {
          await _authService.uploadProfilePicture(selectedImagePath.value);
        } catch (e) {
          _showErrorSnackbar(
            StringConstants.uploadWarning.tr,
            StringConstants.profilePictureNotUploaded.tr,
          );
        }
      }

      final result = await _authService.updateProfile(
        fullName: fullNameController.text.trim(),
        dateOfBirth: apiDate,
        gender: selectedGender.value,
        relationshipStatus: selectedRelationshipStatus.value,
      );

      if (result.status == 1 || result.message != null) {
        _showSuccessSnackbar(
          StringConstants.profileUpdated.tr,
          result.message ?? StringConstants.profileUpdatedSuccess.tr,
        );
        await Future.delayed(const Duration(milliseconds: 500));
        Get.back();
      }
    } catch (e) {
      _showErrorSnackbar(
        StringConstants.updateFailed.tr,
        e.toString().replaceAll('Exception:', '').trim(),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
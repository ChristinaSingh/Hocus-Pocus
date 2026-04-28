import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/apis/api_methods/auth_service.dart';

class MysticalAmbienceController extends GetxController {
  final AuthService _authService = AuthService();

  // ── Observables ────────────────────────────────────────────────────────────
  final count = 0.obs;
  final generalNotification = false.obs;
  final soundS = false.obs;
  final vibrate = false.obs;
  final appUpdates = false.obs;

  final isLoading = true.obs; // true while fetching initial data
  final isSaving = false.obs; // true while pushing update

  // Current language (fetched from API)
  final language = 'English'.obs;

  @override
  void onInit() {
    super.onInit();
    fetchSettings();
  }

  // ── Fetch Settings ─────────────────────────────────────────────────────────
  Future<void> fetchSettings() async {
    try {
      isLoading.value = true;
      final result = await _authService.getSettings();

      if (result.data != null) {
        final d = result.data!;
        language.value = d.language ?? 'English';
        soundS.value = d.soundEnabled ?? false;
        vibrate.value = d.vibrationEnabled ?? false;
        generalNotification.value = d.notificationsEnabled ?? false;
        appUpdates.value = d.autoUpdateEnabled ?? false;
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load settings. Please try again.',
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        icon: const Icon(Icons.error_outline, color: Colors.red),
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ── Toggle handlers — each triggers an immediate API save ─────────────────
  void toggleNotification(bool value) {
    generalNotification.value = value;
    _saveSettings();
  }

  void toggleSoundS(bool value) {
    soundS.value = value;
    _saveSettings();
  }

  void toggleVibrate(bool value) {
    vibrate.value = value;
    _saveSettings();
  }

  void toggleAppUpdates(bool value) {
    appUpdates.value = value;
    _saveSettings();
  }

  // ── Push update to API ─────────────────────────────────────────────────────
  Future<void> _saveSettings() async {
    if (isSaving.value) return; // debounce rapid toggles
    try {
      isSaving.value = true;
      await _authService.updateSettings(
        language: language.value,
        soundEnabled: soundS.value,
        vibrationEnabled: vibrate.value,
        notificationsEnabled: generalNotification.value,
        autoUpdateEnabled: appUpdates.value,
      );
      // Silent success — no snackbar needed for toggle saves
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to save settings.',
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    } finally {
      isSaving.value = false;
    }
  }

  void increment() => count.value++;
}

// lib/app/modules/settings/controllers/setting_screen_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hocus_pocus/app/data/apis/api_methods/auth_service.dart';
import 'package:hocus_pocus/app/routes/app_pages.dart';
import '../../../common/blocked_account_checker.dart';
import '../../../data/apis/api_constants/api_url_constants.dart';
import '../../../data/apis/api_methods/storage_service.dart';
import '../../../data/constants/string_constants.dart';

class UserProfile {
  final String name;
  final String username;
  final String? avatarUrl;

  UserProfile({required this.name, required this.username, this.avatarUrl});
}

class SettingsOption {
  final String titleKey;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  SettingsOption({
    required this.titleKey,
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });
}

class SettingScreenController extends GetxController {
  final user = Rx<UserProfile?>(null);
  final settingsOptions = <SettingsOption>[].obs;
  final isLoggingOut = false.obs;
  final isDeletingAccount = false.obs;
  final isProfileLoading = true.obs;
  final count = 0.obs;

  // ── Delete account password field ──────────────────────────────────────────
  final deletePasswordController = TextEditingController();
  final isDeletePasswordVisible = false.obs;
  final deleteErrorText = ''.obs;

  final _storageService = StorageService();
  final _authService = AuthService();

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
    loadSettingsOptions();

    ever(Get.locale?.obs ?? Rx<Locale?>(null), (_) {
      loadSettingsOptions();
    });
  }

  @override
  void onClose() {
    deletePasswordController.dispose();
    super.onClose();
  }

  // ── Fetch Profile ──────────────────────────────────────────────────────────
  Future<void> fetchProfile() async {
    try {
      isProfileLoading.value = true;
      final profile = await _authService.getProfile();
      if (profile.profile != null) {
        final d = profile.profile!;
        String? finalAvatarUrl;
        if (d.profilePicture != null && d.profilePicture!.isNotEmpty) {
          finalAvatarUrl = d.profilePicture!.startsWith('http')
              ? d.profilePicture
              : '${ApiUrlConstants.imageBaseUrl}${d.profilePicture}';
        }
        user.value = UserProfile(
          name: d.fullName ?? StringConstants.user.tr,
          username: d.email != null
              ? '@${d.email!.split('@').first}'
              : StringConstants.usernameFallback.tr,
          avatarUrl: finalAvatarUrl,
        );
      }
    } catch (e) {
      if (BlockedAccountChecker.handleIfBlocked(e)) return;
      user.value = UserProfile(
        name: StringConstants.user.tr,
        username: StringConstants.usernameFallback.tr,
      );
    } finally {
      isProfileLoading.value = false;
    }
  }

  // ── Settings Options ───────────────────────────────────────────────────────
  void loadSettingsOptions() {
    settingsOptions.value = [
      SettingsOption(
        titleKey: StringConstants.language,
        icon: Icons.language,
        iconColor: const Color(0xffBD00DA),
        onTap: navigateToLanguage,
      ),
      SettingsOption(
        titleKey: StringConstants.mysticalAmbienceguage,
        icon: Icons.nightlight_round,
        iconColor: const Color(0xffBD00DA),
        onTap: navigateToAmbience,
      ),
      SettingsOption(
        titleKey: StringConstants.privacyPolicy,
        icon: Icons.shield_outlined,
        iconColor: const Color(0xffBD00DA),
        onTap: navigateToPrivacyPolicy,
      ),
      SettingsOption(
        titleKey: StringConstants.helpCenter,
        icon: Icons.help_outline,
        iconColor: const Color(0xffBD00DA),
        onTap: navigateToHelpCenter,
      ),
    ];
  }

  // ── Navigation ─────────────────────────────────────────────────────────────
  void navigateToUpdateProfile() =>
      Get.toNamed(Routes.UPDATE_PROFILE)?.then((_) => fetchProfile());

  void navigateToLanguage() => Get.toNamed(Routes.LANGUAGE);
  void navigateToAmbience() => Get.toNamed(Routes.MYSTICAL_AMBIENCE);
  void navigateToPrivacyPolicy() => Get.toNamed(Routes.PRIVACY_POLICY);
  void navigateToHelpCenter() => Get.toNamed(Routes.HELP_CENTER);

  // ── Logout Dialog ──────────────────────────────────────────────────────────
  void logout() {
    Get.dialog(
      Dialog(
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: const Color(0xfffffbed),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.logout, size: 48, color: Color(0xffF44336)),
              const SizedBox(height: 16),
              Obx(() {
                count.value;
                return Text(
                  StringConstants.logout.tr,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                );
              }),
              const SizedBox(height: 8),
              Obx(() {
                count.value;
                return Text(
                  StringConstants.areYouSureLogout.tr,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xffADA4A5),
                  ),
                );
              }),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Get.back(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[200],
                        foregroundColor: Colors.black,
                        padding:
                        const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: Obx(() {
                        count.value;
                        return Text(
                          StringConstants.cancel.tr,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Obx(() {
                      count.value;
                      return ElevatedButton(
                        onPressed: isLoggingOut.value
                            ? null
                            : _performLogout,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xffF44336),
                          disabledBackgroundColor:
                          const Color(0xffF44336).withOpacity(0.6),
                          foregroundColor: Colors.white,
                          padding:
                          const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: isLoggingOut.value
                            ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                            : Text(
                          StringConstants.logout.tr,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  Future<void> _performLogout() async {
    isLoggingOut.value = true;
    try {
      _storageService.clearAll();
      await Future.delayed(const Duration(milliseconds: 500));
      Get.back();
      Get.offAllNamed(Routes.FIRST_CHOOSE_LANGUAGE);
    } catch (_) {
      isLoggingOut.value = false;
      Get.back();
      Get.snackbar(
        StringConstants.error.tr,
        StringConstants.failedToLogout.tr,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        icon: const Icon(Icons.error_outline, color: Colors.red),
      );
    }
  }

  // ── Delete Account Dialog ──────────────────────────────────────────────────
  void showDeleteAccountDialog() {
    // Reset state before showing
    deletePasswordController.clear();
    deleteErrorText.value = '';
    isDeletePasswordVisible.value = false;
    isDeletingAccount.value = false;

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        backgroundColor: const Color(0xfffffbed),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── Danger Icon ────────────────────────────────────────
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF5252), Color(0xFFD32F2F)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF5252).withOpacity(0.35),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.delete_forever_rounded,
                  size: 38,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              // ── Title ──────────────────────────────────────────────
              Obx(() {
                count.value;
                return Text(
                  StringConstants.deleteAccount.tr,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A1A1A),
                    letterSpacing: -0.4,
                  ),
                );
              }),

              const SizedBox(height: 10),

              // ── Warning Message ────────────────────────────────────
              Obx(() {
                count.value;
                return Text(
                  StringConstants.deleteAccountWarning.tr,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF757575),
                    height: 1.5,
                  ),
                );
              }),

              const SizedBox(height: 22),

              // ── Password Field ─────────────────────────────────────
              Obx(() => TextField(
                controller: deletePasswordController,
                obscureText: !isDeletePasswordVisible.value,
                onChanged: (_) {
                  if (deleteErrorText.value.isNotEmpty) {
                    deleteErrorText.value = '';
                  }
                },
                decoration: InputDecoration(
                  hintText: StringConstants.enterYourPassword.tr,
                  hintStyle: const TextStyle(
                    color: Color(0xFFBDBDBD),
                    fontSize: 14,
                  ),
                  prefixIcon: const Icon(
                    Icons.lock_outline_rounded,
                    color: Color(0xffBD00DA),
                    size: 20,
                  ),
                  suffixIcon: GestureDetector(
                    onTap: () {
                      isDeletePasswordVisible.value =
                      !isDeletePasswordVisible.value;
                    },
                    child: Icon(
                      isDeletePasswordVisible.value
                          ? Icons.visibility_rounded
                          : Icons.visibility_off_rounded,
                      color: const Color(0xFFBDBDBD),
                      size: 20,
                    ),
                  ),
                  errorText: deleteErrorText.value.isEmpty
                      ? null
                      : deleteErrorText.value,
                  errorStyle: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFFD32F2F),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(
                      color: Colors.grey.shade200,
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                      color: Color(0xffBD00DA),
                      width: 1.5,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                      color: Color(0xFFD32F2F),
                      width: 1.5,
                    ),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                      color: Color(0xFFD32F2F),
                      width: 1.5,
                    ),
                  ),
                ),
              )),

              const SizedBox(height: 22),

              // ── Action Buttons ─────────────────────────────────────
              Row(
                children: [
                  // Cancel
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        deletePasswordController.clear();
                        deleteErrorText.value = '';
                        Get.back();
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.black87,
                        side: BorderSide(
                          color: Colors.grey.shade300,
                          width: 1.5,
                        ),
                        padding:
                        const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Obx(() {
                        count.value;
                        return Text(
                          StringConstants.cancel.tr,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      }),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Delete
                  Expanded(
                    child: Obx(() {
                      count.value;
                      return ElevatedButton(
                        onPressed: isDeletingAccount.value
                            ? null
                            : _performDeleteAccount,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFD32F2F),
                          disabledBackgroundColor:
                          const Color(0xFFD32F2F).withOpacity(0.55),
                          foregroundColor: Colors.white,
                          padding:
                          const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 2,
                          shadowColor:
                          const Color(0xFFD32F2F).withOpacity(0.4),
                        ),
                        child: isDeletingAccount.value
                            ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.2,
                          ),
                        )
                            : Text(
                          StringConstants.deleteAccount.tr,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  Future<void> _performDeleteAccount() async {
    final password = deletePasswordController.text.trim();

    // ── Local validation ───────────────────────────────────────────
    if (password.isEmpty) {
      deleteErrorText.value = StringConstants.passwordRequired.tr;
      return;
    }

    isDeletingAccount.value = true;
    deleteErrorText.value = '';

    try {
      // Determine lang from current locale
      final lang = Get.locale?.languageCode ?? 'en';

      final result = await _authService.deleteAccount(
        password: password,
        lang: lang,
      );

      if (result.status == 1) {
        // ── Success ─────────────────────────────────────────────
        _storageService.clearAll();
        deletePasswordController.clear();

        Get.back(); // close dialog

        // Show success snackbar briefly before navigating
        Get.snackbar(
          StringConstants.accountDeleted.tr,
          result.message ?? StringConstants.accountDeletedMessage.tr,
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
          duration: const Duration(seconds: 2),
          icon: const Icon(Icons.check_circle_outline, color: Colors.green),
        );

        await Future.delayed(const Duration(seconds: 2));
        Get.offAllNamed(Routes.FIRST_CHOOSE_LANGUAGE);
      } else {
        isDeletingAccount.value = false;
        deleteErrorText.value =
            result.message ?? StringConstants.deleteAccountFailed.tr;
      }
    } catch (e) {
      isDeletingAccount.value = false;
      // Show server error message in the field
      final errMsg = e.toString().replaceAll('Exception:', '').trim();
      deleteErrorText.value = errMsg.isNotEmpty
          ? errMsg
          : StringConstants.deleteAccountFailed.tr;
    }
  }

  void increment() => count.value++;
}
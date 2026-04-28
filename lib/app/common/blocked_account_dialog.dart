// lib/app/data/utils/blocked_account_dialog.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/apis/api_methods/storage_service.dart';
import '../data/constants/string_constants.dart';
import '../routes/app_pages.dart';

class BlockedAccountDialog {
  static bool _isShowing = false;

  /// Call this from anywhere — it guarantees only one dialog shows at a time.
  static void show({String? message}) {
    if (_isShowing) return;
    _isShowing = true;

    Get.dialog(
      PopScope(
        canPop: false, // ← user CANNOT dismiss with back button
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          backgroundColor: const Color(0xFFFFFBED),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ── Blocked Icon ──────────────────────────────────────
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF5252), Color(0xFFD32F2F)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFF5252).withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.block_rounded,
                    size: 44,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 24),

                // ── Title ─────────────────────────────────────────────
                Text(
                  StringConstants.accountBlocked.tr,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A1A1A),
                    letterSpacing: -0.5,
                  ),
                ),

                const SizedBox(height: 12),

                // ── Message ───────────────────────────────────────────
                Text(
                  message ??
                      StringConstants.accountBlockedMessage.tr,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF757575),
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 32),

                // ── Contact Support Button ────────────────────────────
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: _openSupport,
                    icon: const Icon(Icons.support_agent_rounded, size: 22),
                    label: Text(
                      StringConstants.contactSupport.tr,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFBD00DA),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 4,
                      shadowColor:
                      const Color(0xFFBD00DA).withOpacity(0.4),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // ── Logout Button ─────────────────────────────────────
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton.icon(
                    onPressed: _performLogout,
                    icon: const Icon(Icons.logout_rounded, size: 20),
                    label: Text(
                      StringConstants.logoutAndExit.tr,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFD32F2F),
                      side: const BorderSide(
                        color: Color(0xFFD32F2F),
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      barrierDismissible: false, // ← user CANNOT tap outside to dismiss
      barrierColor: Colors.black.withOpacity(0.7),
    ).then((_) {
      _isShowing = false;
    });
  }

  /// Open email / support URL
  static Future<void> _openSupport() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'support@hocuspocusapp.com',
      queryParameters: {
        'subject': 'Account Blocked - Request for Review',
      },
    );

    try {
      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri);
      } else {
        // Fallback: copy email to clipboard
        await Clipboard.setData(
          const ClipboardData(text: 'support@hocuspocusapp.com'),
        );
        Get.toNamed(Routes.HELP_CENTER);
        Get.snackbar(
          StringConstants.emailCopied.tr,
          StringConstants.emailCopiedMessage.tr,
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
          icon: const Icon(Icons.check_circle, color: Colors.green),
        );
      }
    } catch (_) {
      await Clipboard.setData(
        const ClipboardData(text: 'support@hocuspocusapp.com'),
      );
    }
  }

  /// Clear local session and go to login
  static void _performLogout() {
    _isShowing = false;
    StorageService().clearAll();
    Get.back(); // close dialog
    Get.offAllNamed(Routes.FIRST_CHOOSE_LANGUAGE);
  }
}
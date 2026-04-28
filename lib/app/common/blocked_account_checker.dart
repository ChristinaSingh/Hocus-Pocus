// lib/app/data/utils/blocked_account_checker.dart

import 'package:dio/dio.dart';
import 'blocked_account_dialog.dart';

class BlockedAccountChecker {
  /// Returns `true` if the error was a "blocked account" 403 → dialog shown.
  /// Returns `false` otherwise → caller should handle normally.
  static bool handleIfBlocked(dynamic error) {
    if (error is DioException &&
        error.response?.statusCode == 403) {
      final data = error.response?.data;
      String? detail;

      if (data is Map<String, dynamic>) {
        detail = data['detail']?.toString();
      }

      if (detail != null &&
          detail.toLowerCase().contains('blocked')) {
        BlockedAccountDialog.show(message: detail);
        return true;
      }
    }

    // Also handle wrapped Exception strings
    if (error is Exception) {
      final msg = error.toString();
      if (msg.contains('blocked') || msg.contains('403')) {
        if (msg.toLowerCase().contains('blocked')) {
          BlockedAccountDialog.show();
          return true;
        }
      }
    }

    return false;
  }
}
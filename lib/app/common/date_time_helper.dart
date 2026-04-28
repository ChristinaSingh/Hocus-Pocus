import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:timezone/timezone.dart' as tz;

class DateTimeHelper {
  DateTimeHelper._();

  /// Formats a UTC datetime string based on the current app locale.
  /// EN → "03 Apr 2026, 02:30 PM" (device local time)
  /// TR → "03 Nisan 2026 17:30"   (Europe/Istanbul time)
  static String formatDateTime(String? dateTimeString) {
    if (dateTimeString == null || dateTimeString.isEmpty) return '';

    try {
      final DateTime utcDate = DateTime.parse(dateTimeString).toUtc();
      final bool isTurkish = Get.locale?.languageCode == 'tr';

      if (isTurkish) {
        final turkey     = tz.getLocation('Europe/Istanbul');
        final turkeyTime = tz.TZDateTime.from(utcDate, turkey);
        return DateFormat('dd MMMM yyyy HH:mm', 'tr_TR').format(turkeyTime);
      } else {
        final DateTime localTime = utcDate.toLocal();
        return DateFormat('dd MMM yyyy, hh:mm a', 'en_US').format(localTime);
      }
    } catch (_) {
      return dateTimeString ?? '';
    }
  }

  /// Short date only — e.g. "03 Apr 2026" / "03 Nisan 2026"
  static String formatDate(String? dateTimeString) {
    if (dateTimeString == null || dateTimeString.isEmpty) return '';

    try {
      final DateTime utcDate = DateTime.parse(dateTimeString).toUtc();
      final bool isTurkish = Get.locale?.languageCode == 'tr';

      if (isTurkish) {
        final turkey     = tz.getLocation('Europe/Istanbul');
        final turkeyTime = tz.TZDateTime.from(utcDate, turkey);
        return DateFormat('dd MMMM yyyy', 'tr_TR').format(turkeyTime);
      } else {
        return DateFormat('dd MMM yyyy', 'en_US').format(utcDate.toLocal());
      }
    } catch (_) {
      return dateTimeString ?? '';
    }
  }

  /// Time only — e.g. "02:30 PM" / "17:30"
  static String formatTime(String? dateTimeString) {
    if (dateTimeString == null || dateTimeString.isEmpty) return '';

    try {
      final DateTime utcDate = DateTime.parse(dateTimeString).toUtc();
      final bool isTurkish = Get.locale?.languageCode == 'tr';

      if (isTurkish) {
        final turkey     = tz.getLocation('Europe/Istanbul');
        final turkeyTime = tz.TZDateTime.from(utcDate, turkey);
        return DateFormat('HH:mm', 'tr_TR').format(turkeyTime);
      } else {
        return DateFormat('hh:mm a', 'en_US').format(utcDate.toLocal());
      }
    } catch (_) {
      return dateTimeString ?? '';
    }
  }

  /// Relative time — e.g. "Just now", "5 minutes ago" / "Az önce", "5 dakika önce"
  static String formatRelative(String? dateTimeString) {
    if (dateTimeString == null || dateTimeString.isEmpty) return '';

    try {
      final DateTime utcDate  = DateTime.parse(dateTimeString).toUtc();
      final DateTime now      = DateTime.now().toUtc();
      final Duration diff     = now.difference(utcDate);
      final bool isTurkish    = Get.locale?.languageCode == 'tr';

      if (diff.inSeconds < 60) {
        return isTurkish ? 'Az önce' : 'Just now';
      } else if (diff.inMinutes < 60) {
        final m = diff.inMinutes;
        return isTurkish ? '$m dakika önce' : '$m minute${m == 1 ? '' : 's'} ago';
      } else if (diff.inHours < 24) {
        final h = diff.inHours;
        return isTurkish ? '$h saat önce' : '$h hour${h == 1 ? '' : 's'} ago';
      } else if (diff.inDays < 7) {
        final d = diff.inDays;
        return isTurkish ? '$d gün önce' : '$d day${d == 1 ? '' : 's'} ago';
      } else {
        // Fall back to full date for older items
        return formatDate(dateTimeString);
      }
    } catch (_) {
      return dateTimeString ?? '';
    }
  }
}
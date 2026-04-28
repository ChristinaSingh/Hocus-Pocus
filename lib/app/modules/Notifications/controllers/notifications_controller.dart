import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/apis/api_models/notificatio_api_service.dart';
import '../../../data/apis/api_models/notification_model_reponse.dart';
import '../../../data/constants/string_constants.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import 'package:timezone/timezone.dart' as tz;

class NotificationsController extends GetxController {
  final NotificationService _service = NotificationService();

  final isLoading            = true.obs;
  final notifications        = <NotificationItem>[].obs;
  final notificationsEnabled = true.obs;
  final message              = ''.obs;
  final unreadOnly           = false.obs;

  // Tracks which notification IDs are currently being actioned
  final loadingIds = <int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  // ── Fetch ────────────────────────────────────────────────
  Future<void> fetchNotifications() async {
    try {
      isLoading.value = true;
      final result = await _service.getMyNotifications(
        unreadOnly: unreadOnly.value,
      );
      notificationsEnabled.value = result.notificationsEnabled;
      message.value = result.message ?? '';

      if (result.notificationsEnabled) {
        notifications.assignAll(result.data);
      } else {
        notifications.clear();
      }
    } catch (e) {
      _showError(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void toggleUnreadFilter({required bool value}) {
    unreadOnly.value = value;
    fetchNotifications();
  }

  int get unreadCount =>
      notifications.where((n) => !(n.isRead ?? true)).length;

  // ── Mark as Read ─────────────────────────────────────────
  Future<void> markAsRead(int notificationId) async {
    if (loadingIds.contains(notificationId)) return;

    // Optimistic update
    final index = notifications.indexWhere((n) => n.id == notificationId);
    if (index == -1 || (notifications[index].isRead ?? false)) return;

    loadingIds.add(notificationId);
    notifications[index] = notifications[index].copyWithRead();
    notifications.refresh();

    try {
      final result = await _service.markAsRead(notificationId);
      if (!result.isSuccess) {
        // Revert optimistic update on failure
        await fetchNotifications();
        _showError(result.message);
      }
    } catch (e) {
      await fetchNotifications(); // revert
      _showError(e.toString());
    } finally {
      loadingIds.remove(notificationId);
    }
  }

  // ── Delete Single ────────────────────────────────────────
  Future<void> deleteNotification(int notificationId) async {
    final confirmed = await _showConfirmDialog(
      title: StringConstants.deleteNotification.tr,
      message: StringConstants.deleteNotificationConfirm.tr,
    );
    if (!confirmed) return;
    if (loadingIds.contains(notificationId)) return;

    // Optimistic update
    final removed = notifications.firstWhereOrNull((n) => n.id == notificationId);
    notifications.removeWhere((n) => n.id == notificationId);
    loadingIds.add(notificationId);

    try {
      final result = await _service.deleteNotification(notificationId);
      if (result.isSuccess) {
        _showSuccess(result.message);
      } else {
        // Revert
        if (removed != null) notifications.add(removed);
        _showError(result.message);
      }
    } catch (e) {
      if (removed != null) notifications.add(removed);
      _showError(e.toString());
    } finally {
      loadingIds.remove(notificationId);
    }
  }

  // ── Delete All ───────────────────────────────────────────
  Future<void> deleteAllNotifications() async {
    if (notifications.isEmpty) return;

    final confirmed = await _showConfirmDialog(
      title: StringConstants.deleteAllNotifications.tr,
      message: StringConstants.deleteAllNotificationsConfirm.tr,
    );
    if (!confirmed) return;

    final backup = List<NotificationItem>.from(notifications);
    notifications.clear(); // Optimistic update

    try {
      final result = await _service.deleteAllNotifications();
      if (result.isSuccess) {
        _showSuccess(result.message);
      } else {
        notifications.assignAll(backup); // Revert
        _showError(result.message);
      }
    } catch (e) {
      notifications.assignAll(backup); // Revert
      _showError(e.toString());
    }
  }

  // ── Helpers ──────────────────────────────────────────────
  Future<bool> _showConfirmDialog({
    required String title,
    required String message,
  }) async {
    final result = await Get.dialog<bool>(
      AlertDialog(
        title: Text(title),
        content: Text(message),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text(
              StringConstants.cancel.tr,
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: Text(
              StringConstants.confirm.tr,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  void _showSuccess(String msg) {
    Get.snackbar(
      StringConstants.success.tr,
      msg,
      backgroundColor: Colors.green.shade100,
      colorText: Colors.green.shade900,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    );
  }

  void _showError(String msg) {
    Get.snackbar(
      StringConstants.error.tr,
      msg.replaceFirst('Exception: ', ''),
      backgroundColor: Colors.red.shade100,
      colorText: Colors.red.shade900,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
    );
  }


  String formatDateTime(String? dateTimeString) {
    if (dateTimeString == null || dateTimeString.isEmpty) return '';

    try {
      // Parse UTC time
      DateTime utcDate = DateTime.parse(dateTimeString).toUtc();

      // Check language
      bool isTurkish = Get.locale?.languageCode == 'tr';

      if (isTurkish) {
        // Convert to Turkey timezone
        final turkey = tz.getLocation('Europe/Istanbul');
        final turkeyTime = tz.TZDateTime.from(utcDate, turkey);

        // Turkish format
        return DateFormat('dd MMMM yyyy HH:mm', 'tr_TR')
            .format(turkeyTime);
      } else {
        // Local (device) time or keep UTC
        DateTime localTime = utcDate.toLocal();

        // English format
        return DateFormat('dd MMM yyyy, hh:mm a', 'en_US')
            .format(localTime);
      }
    } catch (e) {
      return dateTimeString;
    }
  }

}
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/blocked_account_checker.dart';
import '../../../data/apis/api_methods/auth_service.dart';
import '../../../data/apis/api_models/history_model.dart';
import '../../../data/constants/string_constants.dart';

// ─── Filter Options ─────────────────────────────────────────────────────────
class HistoryFilter {
  final String label;
  final String categoryId; // '' = all, '1'...'4' = specific type

  const HistoryFilter({required this.label, required this.categoryId});
}

// NOTE: labels use StringConstants for translation.
// categoryId stays as a plain string integer — it is sent to the API
// and must never be translated.
final historyFilters = [
  HistoryFilter(label: StringConstants.filterAll,    categoryId: ''),
  HistoryFilter(label: StringConstants.filterTarot,  categoryId: '1'),
  HistoryFilter(label: StringConstants.filterCoffee, categoryId: '2'),
  HistoryFilter(label: StringConstants.filterKatina, categoryId: '3'),
  HistoryFilter(label: StringConstants.filterDream,  categoryId: '4'),
];

// ─── Controller ──────────────────────────────────────────────────────────────
class HistoryScreenController extends GetxController {
  final _authService = AuthService();

  final isLoading    = true.obs;
  final hasError     = false.obs;
  final errorMessage = ''.obs;

  final readings       = <ReadingItem>[].obs;
  final selectedFilter = 0.obs; // index into historyFilters

  @override
  void onInit() {
    super.onInit();
    fetchReadings();
  }

  Future<void> fetchReadings() async {
    try {
      isLoading.value = true;
      hasError.value = false;

      final filter = historyFilters[selectedFilter.value];
      final result = await _authService.getReadings(
        filterCategory: filter.categoryId,
      );

      readings.value = result.readings;
    } catch (e) {
      // ✅ Check if blocked
      if (BlockedAccountChecker.handleIfBlocked(e)) return;

      hasError.value = true;
      errorMessage.value = e.toString();
      debugPrint('[HistoryController] Error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void setFilter(int index) {
    if (selectedFilter.value == index) return;
    selectedFilter.value = index;
    fetchReadings();
  }

  // ─── Group by date header ─────────────────────────────────────────────────
  Map<String, List<ReadingItem>> get groupedReadings {
    final Map<String, List<ReadingItem>> grouped = {};
    final now = DateTime.now();

    for (final item in readings) {
      String key;
      try {
        final date = DateTime.parse(item.createdAt);
        final diff = now.difference(date).inDays;
        if (diff == 0) {
          key = StringConstants.today.tr;       // ✅ 'TODAY' / 'BUGÜN'
        } else if (diff == 1) {
          key = StringConstants.yesterday.tr;   // ✅ 'YESTERDAY' / 'DÜN'
        } else {
          key = item.formattedDate.toUpperCase();
        }
      } catch (_) {
        key = item.formattedDate.isNotEmpty
            ? item.formattedDate.toUpperCase()
            : StringConstants.earlier.tr;       // ✅ 'EARLIER' / 'DAHA ÖNCE'
      }

      grouped.putIfAbsent(key, () => []).add(item);
    }
    return grouped;
  }
}
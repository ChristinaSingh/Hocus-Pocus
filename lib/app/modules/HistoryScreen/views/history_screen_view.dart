import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hocus_pocus/app/common/common_widgets.dart';
import 'package:hocus_pocus/app/data/constants/icons_constant.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

import '../../../data/apis/api_models/history_model.dart';
import '../../../data/constants/string_constants.dart';
import 'reading_detail_view.dart';
import '../controllers/history_screen_controller.dart';

class HistoryScreenView extends GetView<HistoryScreenController> {
  const HistoryScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.lazyPut<HistoryScreenController>(() => HistoryScreenController());

    return Scaffold(
      backgroundColor: const Color(0xfffffbed),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),

            // ── Title ─────────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Text(
                StringConstants.history.tr, // ✅
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),

            // ── Filter chips ──────────────────────────────────────────────
            Obx(
                  () => SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: List.generate(historyFilters.length, (index) {
                    final filter = historyFilters[index];
                    final isSelected = controller.selectedFilter.value == index;
                    return Padding(
                      padding: EdgeInsets.only(
                        right: index < historyFilters.length - 1 ? 12 : 0,
                      ),
                      child: HistoryFilterChip(
                        label: filter.label.tr, // ✅
                        isSelected: isSelected,
                        onTap: () => controller.setFilter(index),
                      ),
                    );
                  }),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ── Body ──────────────────────────────────────────────────────
            Expanded(
              child: Obx(() {
                // Loading
                if (controller.isLoading.value) {
                  return _buildShimmer();
                }

                // Error
                if (controller.hasError.value) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 48,
                          color: Color(0xffADA4A5),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          StringConstants.failedToLoadHistory.tr, // ✅
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: controller.fetchReadings,
                          child: Text(
                            StringConstants.retry.tr, // ✅
                            style: const TextStyle(color: Color(0xffBD00DA)),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                // Empty
                if (controller.readings.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          '🔮',
                          style: TextStyle(fontSize: 48),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          StringConstants.noReadingsFound.tr, // ✅
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xffADA4A5),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          StringConstants.startNewReadingToSeeItHere.tr, // ✅
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xffADA4A5),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                // Readings list grouped by date
                final grouped = controller.groupedReadings;
                return RefreshIndicator(
                  color: const Color(0xffBD00DA),
                  onRefresh: controller.fetchReadings,
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: grouped.length,
                    itemBuilder: (context, index) {
                      final key = grouped.keys.elementAt(index);
                      final items = grouped[key]!;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Date header
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Text(
                              key, // already translated in groupedReadings getter
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          ),

                          // Cards for this date
                          ...items.map((item) => ReadingCard(item: item)),

                          const SizedBox(height: 24),
                        ],
                      );
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmer() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            height: 72,
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        );
      },
    );
  }
}

// ── Filter Chip Widget ─────────────────────────────────────────────────────────
class HistoryFilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const HistoryFilterChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xffBD00DA) : Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}

// ── Reading Card Widget ────────────────────────────────────────────────────────
class ReadingCard extends StatelessWidget {
  final ReadingItem item;

  const ReadingCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.to(() => ReadingDetailView(readingId: item.id)),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon based on reading_type_id
            CommonWidgets.appIcons(
              assetName: _iconForTypeId(item.readingTypeId),
              height: 50.px,
              width: 50.px,
            ),

            const SizedBox(width: 16),

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.readingType,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Text(
                        'Q: ',
                        style: TextStyle(fontSize: 10, color: Color(0xffADA4A5)),
                      ),
                      Expanded(
                        child: Text(
                          item.question,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: Color(0xffBD00DA),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            // Time column
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  item.formattedDate,
                  style: const TextStyle(fontSize: 11, color: Color(0xffADA4A5)),
                ),
                const SizedBox(height: 2),
                Text(
                  item.formattedTime,
                  style: const TextStyle(fontSize: 11, color: Color(0xffADA4A5)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _iconForTypeId(int typeId) {
    switch (typeId) {
      case 2:
        return IconConstants.icCopyHistory;
      default:
        return IconConstants.icTarotHistory;
    }
  }
}
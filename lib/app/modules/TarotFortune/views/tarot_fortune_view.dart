import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../data/apis/api_models/get_tarot_data_for_selction.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/tarot_fortune_controller.dart';

class TarotFortuneView extends GetView<TarotFortuneController> {
  const TarotFortuneView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ──────────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: CommonWidgets.appIcons(
                      assetName: IconConstants.icBack,
                      height: 50.px,
                      width: 50.px,
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Obx(() {
                        controller.count.value;
                        return Text(
                          controller.category?.name ?? StringConstants.tarotFortune.tr,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(width: 50),
                ],
              ),
            ),

            // ── Title & subtitle ─────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    StringConstants.focusYourEnergy.tr,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    StringConstants.selectUpToCards.tr.replaceAll('@count', '${TarotFortuneController.maxSelectable}'),
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.black.withOpacity(0.6),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ── Shuffle message banner ───────────────────────────────────────
            Obx(() {
              if (!controller.showShuffleMessage.value) {
                return const SizedBox.shrink();
              }
              return AnimatedOpacity(
                opacity: controller.showShuffleMessage.value ? 1 : 0,
                duration: const Duration(milliseconds: 400),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xffBD00DA).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xffBD00DA).withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Text('🃏', style: TextStyle(fontSize: 20)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          StringConstants.cardsAreShuffled.tr.replaceAll('@count', '${TarotFortuneController.maxSelectable}'),
                          style: const TextStyle(
                            fontSize: 10,
                            color: Color(0xffBD00DA),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: controller.shuffleCards,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xffBD00DA),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            StringConstants.shuffle.tr,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 12),

            // ── Selection counter ────────────────────────────────────────────
            Obx(
                  () => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${controller.selectedCardIndices.length} / ${TarotFortuneController.maxSelectable} ${StringConstants.selected.tr}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (controller.selectedCardIndices.isNotEmpty)
                      GestureDetector(
                        onTap: () => controller.selectedCardIndices.clear(),
                        child: Text(
                          StringConstants.clearAll.tr,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xffBD00DA),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 8),

            // ── Cards Grid ───────────────────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Obx(() {
                  // Loading state
                  if (controller.isLoadingDeck.value) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CircularProgressIndicator(color: Color(0xffBD00DA)),
                          const SizedBox(height: 16),
                          Text(
                            StringConstants.loadingCards.tr,
                            style: const TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                        ],
                      ),
                    );
                  }

                  // Error state
                  if (controller.deckError.value.isNotEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            size: 48,
                            color: Colors.red,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            controller.deckError.value,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: controller.fetchDeck,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xffBD00DA),
                            ),
                            child: Text(
                              StringConstants.retry.tr,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  // Shuffling animation
                  if (controller.isShuffling.value) {
                    return _buildShufflingAnimation();
                  }

                  // Empty state
                  if (controller.deckCards.isEmpty) {
                    return Center(
                      child: Text(
                        StringConstants.noCardsAvailable.tr,
                        style: const TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    );
                  }

                  // Cards grid
                  return GridView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.65,
                    ),
                    itemCount: controller.deckCards.length,
                    itemBuilder: (context, index) {
                      return Obx(
                            () => TarotCardWidget(
                          index: index,
                          deckCard: controller.deckCards[index],
                          backImageUrl: controller.getCardImageUrl(
                            controller.deckCards[index],
                          ),
                          gradientColors: controller.getGradient(index),
                          isSelected: controller.isSelected(index),
                          selectionNumber: controller.getSelectionNumber(index),
                          onTap: () => controller.selectCard(index),
                        ),
                      );
                    },
                  );
                }),
              ),
            ),

            // ── Continue Button ──────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(10),
              child: Obx(
                    () => GestureDetector(
                  onTap: (controller.isShuffling.value ||
                      controller.isLoadingDeck.value ||
                      controller.isSubmittingReading.value)
                      ? null
                      : controller.onContinuePressed,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: controller.selectedCardIndices.isEmpty
                            ? [Colors.grey[300]!, Colors.grey[400]!]
                            : [
                          const Color(0xffBD00DA),
                          const Color(0xff9800B5),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: controller.selectedCardIndices.isEmpty
                          ? []
                          : [
                        BoxShadow(
                          color: primaryColor.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Center(
                      child: controller.isSubmittingReading.value
                          ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            StringConstants.gettingYourReading.tr,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      )
                          : Text(
                        controller.selectedCardIndices.isEmpty
                            ? StringConstants.selectCardsToContinue.tr
                            : _getRevealButtonText(controller.selectedCardIndices.length),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: controller.selectedCardIndices.isEmpty
                              ? Colors.grey[600]
                              : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getRevealButtonText(int count) {
    final plural = count > 1 ? 's' : '';
    return StringConstants.revealCards.tr
        .replaceAll('@count', '$count')
        .replaceAll('@plural', plural);
  }

  Widget _buildShufflingAnimation() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 800),
            builder: (context, value, child) {
              return Transform.rotate(
                angle: value * 2 * math.pi,
                child: const Text('🃏', style: TextStyle(fontSize: 64)),
              );
            },
          ),
          const SizedBox(height: 20),
          Text(
            StringConstants.shufflingCards.tr,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xffBD00DA),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            StringConstants.focusYourEnergyShort.tr,
            style: const TextStyle(fontSize: 13, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// TAROT CARD WIDGET — Shows back_image from API
// ══════════════════════════════════════════════════════════════════════════════

class TarotCardWidget extends StatelessWidget {
  final int index;
  final DeckCard deckCard;
  final String backImageUrl;
  final List<Color> gradientColors;
  final bool isSelected;
  final int? selectionNumber;
  final VoidCallback onTap;

  const TarotCardWidget({
    super.key,
    required this.index,
    required this.deckCard,
    required this.backImageUrl,
    required this.gradientColors,
    required this.isSelected,
    required this.selectionNumber,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutBack,
        transform: Matrix4.identity()..translate(0.0, isSelected ? -10.0 : 0.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          boxShadow: isSelected
              ? [
            BoxShadow(
              color: const Color(0xffBD00DA).withOpacity(0.3),
              blurRadius: 24,
              spreadRadius: 2,
              offset: const Offset(0, 6),
            ),
            BoxShadow(
              color: const Color(0xffEE44FF).withOpacity(0.1),
              blurRadius: 40,
              spreadRadius: 4,
              offset: const Offset(0, 0),
            ),
          ]
              : [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
          border: isSelected
              ? Border.all(color: const Color(0xffEE44FF), width: 2.5)
              : Border.all(color: Colors.white.withOpacity(0.15), width: 1),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // ── Base card image (asset) ──────────────────────────────
              Image.asset(
                'assets/images/img_card_tarot.png',
                fit: BoxFit.cover,
              ),

              // ── Color overlay: bright purple if selected, dark if not ──
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0xffBD00DA).withOpacity(0.45),
                      const Color(0xff7B00A0).withOpacity(0.25),
                    ],
                  )
                      : LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.indigo.withOpacity(0.45),
                      Colors.black.withOpacity(0.55),
                    ],
                  ),
                ),
              ),

              // ── Sparkle shine sweep when selected ───────────────────
              if (isSelected)
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white.withOpacity(0.18),
                          Colors.transparent,
                          Colors.white.withOpacity(0.06),
                        ],
                        stops: const [0.0, 0.5, 1.0],
                      ),
                    ),
                  ),
                ),

              // ── Selection number badge ────────────────────────────────
              if (isSelected && selectionNumber != null)
                Positioned(
                  top: 6,
                  right: 6,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: const Color(0xffBD00DA),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xffBD00DA).withOpacity(0.6),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        '$selectionNumber',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

              // ── Checkmark glow at bottom when selected ───────────────
              if (isSelected)
                Positioned(
                  bottom: 8,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xffBD00DA).withOpacity(0.85),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        StringConstants.selectedBadge.tr,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
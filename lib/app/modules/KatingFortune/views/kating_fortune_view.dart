import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../data/apis/api_models/katrina_deck_model.dart';
import '../../../data/apis/api_models/katrina_reading_model.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/kating_fortune_controller.dart';

class KatingFortuneView extends GetView<KatingFortuneController> {
  const KatingFortuneView({super.key});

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
                          controller.category?.name ?? 'Katrina Fortune',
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
                    StringConstants.gazeIntoCrystalBall.tr,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    StringConstants.selectKatrinaCards.tr.replaceAll('@count', '${KatingFortuneController.maxSelectable}'),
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
                opacity: 1,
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
                      const Text('🔮', style: TextStyle(fontSize: 20)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          StringConstants.cardsShuffledKatrina.tr.replaceAll('@count', '${KatingFortuneController.maxSelectable}'),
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
                          child: const Text(
                            '↺ Shuffle',
                            style: TextStyle(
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
                      '${controller.selectedCardIndices.length} / ${KatingFortuneController.maxSelectable} selected',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (controller.selectedCardIndices.isNotEmpty)
                      GestureDetector(
                        onTap: () => controller.selectedCardIndices.clear(),
                        child:  Text(
                          StringConstants.clearAll.tr,
                          style: TextStyle(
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
                  if (controller.isLoadingDeck.value) {
                    return  Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(color: Color(0xffBD00DA)),
                          SizedBox(height: 16),
                          Text(
                            StringConstants.loadingCards.tr,
                            style: TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                        ],
                      ),
                    );
                  }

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
                            child:  Text(
                              StringConstants.retry.tr,
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  if (controller.isShuffling.value) {
                    return _buildShufflingAnimation();
                  }

                  if (controller.deckCards.isEmpty) {
                    return  Center(
                      child: Text(
                        StringConstants.noCardsAvailable.tr,
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    );
                  }

                  return GridView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.65,
                        ),
                    itemCount: controller.deckCards.length,
                    itemBuilder: (context, index) {
                      return Obx(
                        () => KatrinaCardWidget(
                          index: index,
                          deckCard: controller.deckCards[index],
                          backImageUrl: controller.getCardBackUrl(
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
                  onTap:
                      (controller.isShuffling.value ||
                          controller.isLoadingDeck.value ||
                          controller.isSubmitting.value)
                      ? null
                      : controller.onContinuePressed,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors:
                            controller.selectedCardIndices.length <
                                KatingFortuneController.maxSelectable
                            ? [Colors.grey[300]!, Colors.grey[400]!]
                            : [
                                const Color(0xffBD00DA),
                                const Color(0xff9800B5),
                              ],
                      ),
                      borderRadius: BorderRadius.circular(40),
                      boxShadow:
                          controller.selectedCardIndices.length <
                              KatingFortuneController.maxSelectable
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
                      child: controller.isSubmitting.value
                          ?  Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(width: 12),
                                Text(
                                  StringConstants.gettingYourReading.tr,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            )
                          : Text(
                        controller.selectedCardIndices.isEmpty
                            ? StringConstants.selectKatrinaCardsCount.tr.replaceAll('@count', '${KatingFortuneController.maxSelectable}')
                            : controller.selectedCardIndices.length < KatingFortuneController.maxSelectable
                            ? '${controller.selectedCardIndices.length} / ${KatingFortuneController.maxSelectable} ${StringConstants.selected.tr}'
                            : StringConstants.revealYourFortune.tr,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color:
                                    controller.selectedCardIndices.length <
                                        KatingFortuneController.maxSelectable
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

  Widget _buildShufflingAnimation() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 800),
            builder: (context, value, child) => Transform.rotate(
              angle: value * 2 * math.pi,
              child: const Text('🔮', style: TextStyle(fontSize: 64)),
            ),
          ),
          const SizedBox(height: 20),
           Text(
             StringConstants.shufflingCards.tr,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xffBD00DA),
            ),
          ),
          const SizedBox(height: 8),
           Text(
            StringConstants.focusYourEnergy.tr,
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// KATRINA CARD WIDGET
// ══════════════════════════════════════════════════════════════════════════════

class KatrinaCardWidget extends StatelessWidget {
  final int index;
  final KatrinaCard deckCard;
  final String backImageUrl;
  final List<Color> gradientColors;
  final bool isSelected;
  final int? selectionNumber;
  final VoidCallback onTap;

  const KatrinaCardWidget({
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
                    color: const Color(0xffBD00DA).withOpacity(0.7),
                    blurRadius: 24,
                    spreadRadius: 2,
                    offset: const Offset(0, 6),
                  ),
                  BoxShadow(
                    color: const Color(0xffEE44FF).withOpacity(0.3),
                    blurRadius: 40,
                    offset: Offset.zero,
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
              // ── Card back image from API ─────────────────────────────────
              if (backImageUrl.isNotEmpty)
                Image.network(
                  backImageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _buildFallback(),
                  loadingBuilder: (_, child, progress) {
                    if (progress == null) return child;
                    return _buildFallback(showLoading: true);
                  },
                )
              else
                Image.asset(
                  'assets/images/img_card_tarot.png',
                  fit: BoxFit.cover,
                ),

              // ── Colour overlay ────────────────────────────────────────────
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
                            Colors.indigo.withOpacity(0.3),
                            Colors.black.withOpacity(0.45),
                          ],
                        ),
                ),
              ),

              // ── Shine sweep when selected ─────────────────────────────────
              if (isSelected)
                Container(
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

              // ── Selection number badge ────────────────────────────────────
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

              // ── Selected label ────────────────────────────────────────────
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
                        color: const Color(0xffBD00DA).withOpacity(0.9),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child:  Text(
                        StringConstants.selected.tr,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.w700,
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

  Widget _buildFallback({bool showLoading = false}) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: gradientColors,
        ),
      ),
      child: showLoading
          ? const Center(
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white54,
                ),
              ),
            )
          : Center(
              child: Text(
                '🔮',
                style: TextStyle(
                  fontSize: 28,
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
            ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// KATRINA READING RESULT SHEET
// ══════════════════════════════════════════════════════════════════════════════

class KatrinaReadingResultSheet extends StatefulWidget {
  final KatrinaReadingData reading;
  final int remainingTokens;

  const KatrinaReadingResultSheet({
    super.key,
    required this.reading,
    required this.remainingTokens,
  });

  @override
  State<KatrinaReadingResultSheet> createState() =>
      _KatrinaReadingResultSheetState();
}

class _KatrinaReadingResultSheetState extends State<KatrinaReadingResultSheet>
    with TickerProviderStateMixin {
  int _currentCardIndex = 0;
  bool _showFullReading = false;
  bool _isFlipped = false;
  bool _showDetails = false;

  late AnimationController _flipController;
  late Animation<double> _flipAnim;

  @override
  void initState() {
    super.initState();
    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _flipAnim = CurvedAnimation(
      parent: _flipController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  void _revealCard() {
    if (_isFlipped) return;
    _flipController.forward();
    Future.delayed(const Duration(milliseconds: 350), () {
      if (mounted) {
        setState(() {
          _isFlipped = true;
          _showDetails = false;
        });
      }
      Future.delayed(const Duration(milliseconds: 200), () {
        if (mounted) setState(() => _showDetails = true);
      });
    });
  }

  void _nextCard() {
    final cards = widget.reading.cards ?? [];
    if (_currentCardIndex < cards.length - 1) {
      setState(() {
        _currentCardIndex++;
        _isFlipped = false;
        _showDetails = false;
      });
      _flipController.reset();
    } else {
      setState(() => _showFullReading = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cards = widget.reading.cards ?? [];
    return SafeArea(
      child: Container(
        height: MediaQuery.of(context).size.height * 0.90,
        decoration: const BoxDecoration(
          color: Color(0xFFFFF8F0),
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: _showFullReading
            ? _buildFullReadingView(cards)
            : _buildCardRevealView(cards),
      ),
    );
  }

  Widget _buildHandle() => Column(
    children: [
      const SizedBox(height: 12),
      Container(
        width: 44,
        height: 5,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(3),
        ),
      ),
      const SizedBox(height: 12),
    ],
  );

  Widget _buildQuestionBadge() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 24),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xffBD00DA).withOpacity(0.08),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xffBD00DA).withOpacity(0.2)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🔮', style: TextStyle(fontSize: 14)),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  '"${widget.reading.question ?? ''}"',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    color: Color(0xffBD00DA),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _buildCardRevealView(List<KatrinaReadingCard> cards) {
    if (cards.isEmpty) return const Center(child: Text('No cards'));
    final card = cards[_currentCardIndex];
    final isLast = _currentCardIndex == cards.length - 1;

    return Column(
      children: [
        _buildHandle(),
        _buildQuestionBadge(),
        // Progress
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Card ${_currentCardIndex + 1} of ${cards.length}',
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xffBD00DA),
                  fontWeight: FontWeight.w700,
                ),
              ),
              Row(
                children: List.generate(
                  cards.length,
                  (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.only(left: 4),
                    width: i == _currentCardIndex ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i <= _currentCardIndex
                          ? const Color(0xffBD00DA)
                          : Colors.grey[300],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),

        // Card area
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: _isFlipped ? _buildRevealedCard(card) : _buildFlipCard(card),
          ),
        ),

        // Bottom action
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          child: _isFlipped ? _buildNextButton(isLast) : _buildTapHint(),
        ),
      ],
    );
  }

  Widget _buildFlipCard(KatrinaReadingCard card) {
    return GestureDetector(
      onTap: _revealCard,
      child: AnimatedBuilder(
        animation: _flipAnim,
        builder: (context, _) {
          final angle = _flipAnim.value * math.pi;
          final isFrontHalf = angle < math.pi / 2;
          return Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(angle),
            alignment: Alignment.center,
            child: isFrontHalf
                ? _buildCardBack(card)
                : Transform(
                    transform: Matrix4.identity()..rotateY(math.pi),
                    alignment: Alignment.center,
                    child: _buildCardFront(card),
                  ),
          );
        },
      ),
    );
  }

  Widget _buildCardBack(KatrinaReadingCard card) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF3D0066), Color(0xFF9900CC), Color(0xFF6600AA)],
          stops: [0.0, 0.5, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF9900CC).withOpacity(0.5),
            blurRadius: 30,
            spreadRadius: 2,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(0.3),
                  width: 2,
                ),
                color: Colors.white.withOpacity(0.1),
              ),
              child: const Center(
                child: Text('🔮', style: TextStyle(fontSize: 44)),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              card.positionMeaning ?? '',
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 13,
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withOpacity(0.3)),
              ),
              child:  Text(
                StringConstants.tapToReveal.tr,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardFront(KatrinaReadingCard card) {
    final url = card.cardImageUrl;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: const Color(0xffBD00DA).withOpacity(0.3),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: url.isNotEmpty
          ? ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _fallbackFace(card),
                loadingBuilder: (_, child, progress) {
                  if (progress == null) return child;
                  return Center(
                    child: CircularProgressIndicator(
                      value: progress.expectedTotalBytes != null
                          ? progress.cumulativeBytesLoaded /
                                progress.expectedTotalBytes!
                          : null,
                      color: const Color(0xffBD00DA),
                    ),
                  );
                },
              ),
            )
          : _fallbackFace(card),
    );
  }

  Widget _fallbackFace(KatrinaReadingCard card) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFF1A0033), Color(0xFF4A0080)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🌟', style: TextStyle(fontSize: 56)),
            const SizedBox(height: 16),
            Text(
              card.cardName ?? '',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRevealedCard(KatrinaReadingCard card) {
    final url = card.cardImageUrl;
    return AnimatedOpacity(
      opacity: _showDetails ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 400),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // Card image
            Container(
              height: 240,
              width: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(0),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xffBD00DA).withOpacity(0.35),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(0),
                child: url.isNotEmpty
                    ? Image.network(
                        url,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _fallbackFace(card),
                      )
                    : _fallbackFace(card),
              ),
            ),
            const SizedBox(height: 16),

            // Card name
            Text(
              card.cardName ?? '',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: Color(0xFF1A0033),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            if (card.positionMeaning != null)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xffBD00DA).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  card.positionMeaning!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xffBD00DA),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            const SizedBox(height: 16),

            // Meaning
            if (card.meaning != null && card.meaning!.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xffBD00DA).withOpacity(0.07),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xffBD00DA).withOpacity(0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Row(
                      children: [
                        Text('✨', style: TextStyle(fontSize: 14)),
                        SizedBox(width: 6),
                        Text(
                          StringConstants.meaning.tr,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: Color(0xffBD00DA),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      card.meaning!,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF330050),
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 12),

            // Keywords
            if (card.keywords != null && card.keywords!.isNotEmpty) ...[
               Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  StringConstants.keywords.tr,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A0033),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: card.keywords!
                    .map(
                      (k) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xffBD00DA).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: const Color(0xffBD00DA).withOpacity(0.3),
                          ),
                        ),
                        child: Text(
                          k,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xffBD00DA),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTapHint() =>  Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text('👇 ', style: TextStyle(fontSize: 16)),
      Text(
        StringConstants.tapCardToReveal.tr,
        style: TextStyle(
          fontSize: 15,
          color: Color(0xffBD00DA),
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  );

  Widget _buildNextButton(bool isLast) => GestureDetector(
    onTap: _nextCard,
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xffBD00DA), Color(0xff7800A0)],
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: const Color(0xffBD00DA).withOpacity(0.4),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Center(
        child: Text(
          isLast ?  StringConstants.viewFullReading.tr :  StringConstants.nextCard.tr,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
      ),
    ),
  );

  Widget _buildFullReadingView(List<KatrinaReadingCard> cards) {
    return Column(
      children: [
        _buildHandle(),
         Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            StringConstants.yourKatrinaReading.tr,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: Color(0xffBD00DA),
            ),
          ),
        ),
        const SizedBox(height: 8),
        _buildQuestionBadge(),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF00AAB3).withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${StringConstants.remainingTokensSymbol.tr} ${widget.remainingTokens}',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF00AAB3),
              ),
            ),
          ),
        ),
        const Divider(height: 20, indent: 24, endIndent: 24),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Horizontal card strip
                SizedBox(
                  height: 130,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: cards.length,
                    itemBuilder: (context, i) {
                      final c = cards[i];
                      final url = c.cardImageUrl;
                      return Container(
                        width: 80,
                        margin: const EdgeInsets.only(right: 10),
                        child: Column(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(0),
                                child: url.isNotEmpty
                                    ? Image.network(
                                        url,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) =>
                                            _miniCardFallback(),
                                      )
                                    : _miniCardFallback(),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              c.cardName ?? '',
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF333333),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),

                // Interpretation
                if (widget.reading.interpretation != null &&
                    widget.reading.interpretation!.isNotEmpty) ...[
                   Text(
                    StringConstants.fullInterpretationBook.tr,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF1A0033),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 16,
                        ),
                      ],
                    ),
                    child: Text(
                      widget.reading.interpretation!,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF2A0040),
                        height: 1.8,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],

                // Cards list
                 Text(
                  StringConstants.yourCardsCard.tr,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF1A0033),
                  ),
                ),
                const SizedBox(height: 12),
                ...cards.map((c) => _buildCardTile(c)),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),

        // Done button
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 36),
          child: GestureDetector(
            onTap: () {
              Get.back();
              Get.back();
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xffBD00DA), Color(0xff7800A0)],
                ),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xffBD00DA).withOpacity(0.4),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child:  Center(
                child: Text(
                  StringConstants.done.tr,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _miniCardFallback() => Container(
    color: const Color(0xFF4A0080),
    child: const Center(child: Text('🔮', style: TextStyle(fontSize: 20))),
  );

  Widget _buildCardTile(KatrinaReadingCard card) {
    final url = card.cardImageUrl;
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: const Color(0xffBD00DA).withOpacity(0.08),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(0),
            child: SizedBox(
              width: 64,
              height: 96,
              child: url.isNotEmpty
                  ? Image.network(
                      url,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _miniCardFallback(),
                    )
                  : _miniCardFallback(),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  card.cardName ?? '',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A0033),
                  ),
                ),
                if (card.positionMeaning != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      card.positionMeaning!,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xffBD00DA),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                if (card.meaning != null && card.meaning!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      card.meaning!,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF444444),
                        height: 1.5,
                      ),
                    ),
                  ),
                if (card.keywords != null && card.keywords!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Wrap(
                      spacing: 4,
                      runSpacing: 4,
                      children: card.keywords!
                          .take(4)
                          .map(
                            (k) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(
                                  0xffBD00DA,
                                ).withOpacity(0.08),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                k,
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Color(0xffBD00DA),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

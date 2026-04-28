import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/constants/string_constants.dart';
import '../controllers/dreams_controller.dart';

const _bg = Color(0xFFFFFBED);
const _primary = Color(0xFFBD00DA);
const _purple = Color(0xFF9810FA);
const _darkText = Color(0xFF181C2E);
const _darkPurple = Color(0xFF251264);
const _grey = Color(0xFF8E8E93);
const _hintColor = Color(0xFFADA4A5);
const _cardBg = Color(0xFFFFFFFF);
const _borderColor = Color(0xFFF0F0F0);
const _secondary = Color(0xFFFCF1D3);
const _activeColor = Color(0xFFE9E9E9);
const _icBackBg = Color(0xFFEDF1F5);

class DreamsView extends GetView<DreamsController> {
  const DreamsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          const Positioned.fill(child: _DecorativeBackground()),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    controller: controller.scrollController,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        _buildHeroSection(),
                        const SizedBox(height: 28),
                        _buildInputCard(),
                        const SizedBox(height: 20),
                        _buildInterpretButton(),
                        const SizedBox(height: 28),
                        Obx(() {
                          if (controller.isLoading.value) {
                            return _MysticLoadingCard(
                                phase: controller.loadingPhase.value);
                          }
                          if (controller.errorMessage.value.isNotEmpty) {
                            return _buildErrorCard();
                          }
                          if (controller.hasResult.value) {
                            return _buildResultCard();
                          }
                          return _buildTipsCard();
                        }),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Header ─────────────────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: _icBackBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _activeColor),
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: _darkText, size: 18),
            ),
          ),
           Expanded(
            child: Center(
              child: Text(
                StringConstants.dreamInterpretation.tr,
                style: TextStyle(
                  color: _darkText,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ),
          Obx(() {
            if (!controller.hasResult.value) return const SizedBox(width: 42);
            return GestureDetector(
              onTap: controller.clearAll,
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: _icBackBg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _activeColor),
                ),
                child:
                const Icon(Icons.refresh_rounded, color: _darkText, size: 20),
              ),
            );
          }),
        ],
      ),
    );
  }

  // ── Hero Section ───────────────────────────────────────────────────────────
  Widget _buildHeroSection() {
    return Column(
      children: [
        SizedBox(
          height: 90,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 86,
                height: 86,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _primary.withOpacity(0.1),
                ),
              ),
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [_primary, _purple],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _primary.withOpacity(0.35),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(Icons.nightlight_round,
                    color: Colors.white, size: 36),
              ),
              Positioned(
                top: 4,
                right: 58,
                child: Icon(Icons.auto_awesome,
                    color: _primary.withOpacity(0.85), size: 16),
              ),
              Positioned(
                bottom: 8,
                right: 50,
                child: Icon(Icons.auto_awesome,
                    color: _purple.withOpacity(0.6), size: 10),
              ),
              Positioned(
                top: 8,
                left: 53,
                child: Icon(Icons.auto_awesome,
                    color: const Color(0xFF9390CC).withOpacity(0.8), size: 13),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
         Text(
          StringConstants.whatDidYouDreamAbout.tr,
          style: TextStyle(
            color: _darkText,
            fontSize: 22,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.2,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          StringConstants.dreamDescriptionSubtitle.tr,
          style: TextStyle(color: _grey, fontSize: 13.5, height: 1.5),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  // ── Input Card ─────────────────────────────────────────────────────────────
  Widget _buildInputCard() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: _cardBg,
        border: Border.all(color: _borderColor, width: 1.5),
        boxShadow: [
          BoxShadow(
              color: _primary.withOpacity(0.08),
              blurRadius: 24,
              offset: const Offset(0, 8)),
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: _primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.edit_note_rounded,
                      color: _primary, size: 18),
                ),
                const SizedBox(width: 10),
                 Text(
                  StringConstants.yourDream.tr,
                  style: TextStyle(
                      color: _darkText,
                      fontSize: 15,
                      fontWeight: FontWeight.w700),
                ),
                const Spacer(),
                Obx(() => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: controller.wordCount.value >= 5
                        ? _primary.withOpacity(0.12)
                        : _icBackBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${controller.wordCount.value} ${StringConstants.words.tr}',
                    style: TextStyle(
                      color: controller.wordCount.value >= 5
                          ? _primary
                          : _hintColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
            child: TextField(
              controller: controller.dreamTextController,
              maxLines: 7,
              minLines: 5,
              style: const TextStyle(
                  color: _darkText, fontSize: 15, height: 1.6),
              decoration: InputDecoration(
                hintText:
                StringConstants.dreamPlaceholder.tr,
                hintStyle: TextStyle(
                    color: _hintColor.withOpacity(0.7),
                    fontSize: 14,
                    height: 1.6),
                border: InputBorder.none,
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              ),
              cursorColor: _primary,
            ),
          ),
          Container(
            margin: const EdgeInsets.fromLTRB(16, 4, 16, 14),
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  _primary.withOpacity(0.25),
                  Colors.transparent
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Row(
              children: [
                Icon(Icons.lock_outline_rounded,
                    color: _grey.withOpacity(0.6), size: 13),
                const SizedBox(width: 6),
                Text(
                  StringConstants.yourDreamIsPrivate.tr,
                  style:
                  TextStyle(color: _grey.withOpacity(0.6), fontSize: 11.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Interpret Button ───────────────────────────────────────────────────────
  Widget _buildInterpretButton() {
    return Obx(() {
      final loading = controller.isLoading.value;
      return GestureDetector(
        onTap: loading ? null : controller.interpretDream,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          height: 58,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: loading
                ? LinearGradient(colors: [
              _primary.withOpacity(0.45),
              _purple.withOpacity(0.45)
            ])
                : const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [_primary, _purple],
            ),
            boxShadow: loading
                ? []
                : [
              BoxShadow(
                  color: _primary.withOpacity(0.45),
                  blurRadius: 20,
                  offset: const Offset(0, 6))
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!loading) ...[
                const Icon(Icons.auto_awesome, color: Colors.white, size: 20),
                const SizedBox(width: 10),
              ],
              Text(
                loading ? StringConstants.readingYourDream.tr : StringConstants.interpretMyDream.tr,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3),
              ),
            ],
          ),
        ),
      );
    });
  }

  // ── Error Card ─────────────────────────────────────────────────────────────
  Widget _buildErrorCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: const Color(0xFFFF383C).withOpacity(0.06),
        border:
        Border.all(color: const Color(0xFFFF383C).withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFFF383C).withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.error_outline,
                color: Color(0xFFFF383C), size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Obx(() => Text(
              controller.errorMessage.value,
              style: const TextStyle(
                  color: _darkText, fontSize: 13.5, height: 1.4),
            )),
          ),
        ],
      ),
    );
  }

  // ── Tips Card ──────────────────────────────────────────────────────────────
  Widget _buildTipsCard() {
    final tips = [
      ('🌙', StringConstants.beSpecific.tr, StringConstants.beSpecificDesc.tr),
      ('✨', StringConstants.includeEmotions.tr, StringConstants.includeEmotionsDesc.tr),
      ('🔮', StringConstants.noteKeySymbols.tr, StringConstants.noteKeySymbolsDesc.tr),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            StringConstants.tipsForBetterInterpretation.tr,
            style: TextStyle(
                color: _grey.withOpacity(0.7),
                fontSize: 11.5,
                letterSpacing: 0.9,
                fontWeight: FontWeight.w600),
          ),
        ),
        ...tips.map(
              (tip) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: _cardBg,
              border: Border.all(color: _borderColor),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 8,
                    offset: const Offset(0, 2))
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                      color: _secondary,
                      borderRadius: BorderRadius.circular(12)),
                  child: Center(
                      child: Text(tip.$1,
                          style: const TextStyle(fontSize: 22))),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(tip.$2,
                          style: const TextStyle(
                              color: _darkText,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600)),
                      const SizedBox(height: 2),
                      Text(tip.$3,
                          style: const TextStyle(
                              color: _hintColor, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ── Result Card ────────────────────────────────────────────────────────────
  Widget _buildResultCard() {
    return Obx(() {
      final text = controller.interpretationResult.value;
      final wc = text.trim().split(RegExp(r'\s+')).length;

      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: _cardBg,
          border: Border.all(color: _borderColor, width: 1.5),
          boxShadow: [
            BoxShadow(
                color: _primary.withOpacity(0.1),
                blurRadius: 30,
                offset: const Offset(0, 10)),
            BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 12,
                offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(23),
                  topRight: Radius.circular(23),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    _primary.withOpacity(0.08),
                    _purple.withOpacity(0.05)
                  ],
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _primary.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.auto_awesome,
                        color: _primary, size: 18),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         Text(
                          StringConstants.yourDreamInterpretation.tr,
                          style: TextStyle(
                              color: _darkText,
                              fontSize: 15,
                              fontWeight: FontWeight.w700),
                        ),
                        if (controller.remainingTokens.value > 0)
                          Text(
                            '${controller.remainingTokens.value} ${StringConstants.tokensRemaining.tr}',
                            style: TextStyle(
                                color: _primary.withOpacity(0.7),
                                fontSize: 11,
                                fontWeight: FontWeight.w500),
                          ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: _primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: _primary.withOpacity(0.25)),
                    ),
                    child: Text(
                      '$wc ${StringConstants.words.tr}',
                      style: const TextStyle(
                          color: _primary,
                          fontSize: 11,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),

            // Divider
            Container(
              height: 1,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    _primary.withOpacity(0.3),
                    Colors.transparent
                  ],
                ),
              ),
            ),

            // Interpretation text
            Padding(
              padding: const EdgeInsets.all(20),
              child: _buildFormattedText(text),
            ),

            // Actions
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Row(
                children: [
                  Expanded(
                    child: _buildActionButton(
                      icon: Icons.refresh_rounded,
                      label:StringConstants.newDream.tr,
                      onTap: controller.clearAll,
                      isPrimary: false,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildActionButton(
                      icon: Icons.share_rounded,
                      label: StringConstants.share.tr,
                      onTap: () {},
                      isPrimary: true,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildFormattedText(String text) {
    // Clean ** markdown bold markers for display
    final cleaned = text.replaceAllMapped(
      RegExp(r'\*\*(.+?)\*\*'),
          (m) => m.group(1) ?? '',
    );

    final paragraphs =
    cleaned.split('\n\n').where((p) => p.trim().isNotEmpty).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: paragraphs.asMap().entries.map((entry) {
        final paragraph = entry.value.trim();
        final looksLikeHeading = paragraph.length < 60 &&
            !paragraph.contains('.') &&
            entry.key > 0;

        if (looksLikeHeading) {
          return Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 6),
            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
                border:
                Border.all(color: _primary.withOpacity(0.15)),
              ),
              child: Text(
                paragraph,
                style: const TextStyle(
                  color: _primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Text(
            paragraph,
            style: TextStyle(
              color: entry.key == 0 ? _darkText : _darkText.withOpacity(0.75),
              fontSize: entry.key == 0 ? 15.5 : 14.5,
              height: 1.7,
              fontWeight: entry.key == 0 ? FontWeight.w500 : FontWeight.w400,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required bool isPrimary,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: isPrimary
              ? const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [_primary, _purple])
              : null,
          color: isPrimary ? null : _icBackBg,
          border: isPrimary ? null : Border.all(color: _activeColor),
          boxShadow: isPrimary
              ? [
            BoxShadow(
                color: _primary.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 4))
          ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon,
                color: isPrimary ? Colors.white : _darkText, size: 17),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                  color: isPrimary ? Colors.white : _darkText,
                  fontSize: 14,
                  fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// MYSTIC LOADING CARD — Beautiful multi-phase animated loader
// ══════════════════════════════════════════════════════════════════════════════

class _MysticLoadingCard extends StatefulWidget {
  final int phase;
  const _MysticLoadingCard({required this.phase});

  @override
  State<_MysticLoadingCard> createState() => _MysticLoadingCardState();
}

class _MysticLoadingCardState extends State<_MysticLoadingCard>
    with TickerProviderStateMixin {
  late AnimationController _orbController;
  late AnimationController _starController;
  late AnimationController _pulseController;
  late AnimationController _ringController;

  late Animation<double> _orbRotation;
  late Animation<double> _pulseAnim;
  late Animation<double> _ringAnim;

  @override
  void initState() {
    super.initState();

    _orbController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    _starController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    _ringController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _orbRotation = Tween<double>(begin: 0, end: 2 * math.pi)
        .animate(_orbController);
    _pulseAnim =
        Tween<double>(begin: 0.92, end: 1.08).animate(CurvedAnimation(
          parent: _pulseController,
          curve: Curves.easeInOut,
        ));
    _ringAnim = Tween<double>(begin: 0, end: 2 * math.pi)
        .animate(_ringController);
  }

  @override
  void dispose() {
    _orbController.dispose();
    _starController.dispose();
    _pulseController.dispose();
    _ringController.dispose();
    super.dispose();
  }

  // Phase labels + icons
  static final _phases = [
    (icon: '🌙', label: StringConstants.preparingMysticChamber.tr),
    (icon: '🔮', label: StringConstants.consultingDreamOracle.tr),
    (icon: '✨', label: StringConstants.weavingInterpretation.tr),
    (icon: '🌟', label: StringConstants.almostReady.tr),
  ];

  @override
  Widget build(BuildContext context) {
    final phase = widget.phase.clamp(0, 3);
    final phaseData = _phases[phase];

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: _cardBg,
        border: Border.all(color: _borderColor, width: 1.5),
        boxShadow: [
          BoxShadow(
              color: _primary.withOpacity(0.12),
              blurRadius: 32,
              offset: const Offset(0, 12)),
        ],
      ),
      child: Column(
        children: [
          // ── Animated orb ────────────────────────────────────────────
          SizedBox(
            width: 140,
            height: 140,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Outer rotating ring
                AnimatedBuilder(
                  animation: _ringAnim,
                  builder: (_, __) => Transform.rotate(
                    angle: _ringAnim.value,
                    child: Container(
                      width: 132,
                      height: 132,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _primary.withOpacity(0.15),
                          width: 1.5,
                        ),
                      ),
                      child: CustomPaint(
                        painter: _DashedCirclePainter(
                            color: _primary.withOpacity(0.3)),
                      ),
                    ),
                  ),
                ),

                // Middle slow-reverse ring
                AnimatedBuilder(
                  animation: _ringAnim,
                  builder: (_, __) => Transform.rotate(
                    angle: -_ringAnim.value * 0.6,
                    child: Container(
                      width: 108,
                      height: 108,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _purple.withOpacity(0.12),
                          width: 1,
                        ),
                      ),
                    ),
                  ),
                ),

                // Orbiting sparkles
                AnimatedBuilder(
                  animation: _orbRotation,
                  builder: (_, __) {
                    return SizedBox(
                      width: 130,
                      height: 130,
                      child: Stack(
                        children: List.generate(5, (i) {
                          final angle =
                              _orbRotation.value + (i * 2 * math.pi / 5);
                          const r = 55.0;
                          final x = 65 + r * math.cos(angle) - 5;
                          final y = 65 + r * math.sin(angle) - 5;
                          final sizes = [8.0, 6.0, 10.0, 5.0, 7.0];
                          final opacities = [0.9, 0.5, 0.8, 0.4, 0.7];
                          return Positioned(
                            left: x,
                            top: y,
                            child: Opacity(
                              opacity: opacities[i],
                              child: Text('✦',
                                  style: TextStyle(
                                      fontSize: sizes[i],
                                      color: i.isEven ? _primary : _purple)),
                            ),
                          );
                        }),
                      ),
                    );
                  },
                ),

                // Pulsing center orb
                AnimatedBuilder(
                  animation: _pulseAnim,
                  builder: (_, __) => Transform.scale(
                    scale: _pulseAnim.value,
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const RadialGradient(
                          colors: [
                            Color(0xFFE040FF),
                            _primary,
                            _purple,
                          ],
                          stops: [0.0, 0.5, 1.0],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _primary.withOpacity(0.55),
                            blurRadius: 28 + (_pulseAnim.value - 0.92) * 50,
                            spreadRadius:
                            4 + (_pulseAnim.value - 0.92) * 20,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          phaseData.icon,
                          style: const TextStyle(fontSize: 32),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ── Phase label ──────────────────────────────────────────────
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            transitionBuilder: (child, anim) => FadeTransition(
              opacity: anim,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.3),
                  end: Offset.zero,
                ).animate(anim),
                child: child,
              ),
            ),
            child: Text(
              phaseData.label,
              key: ValueKey(phase),
              style: const TextStyle(
                color: _darkText,
                fontSize: 17,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            StringConstants.universeDecoding.tr,
            style:
            TextStyle(color: _grey, fontSize: 13, height: 1.5),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 24),

          // ── Phase progress dots ──────────────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (i) {
              final active = i < phase;
              final current = i == phase - 1;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                margin: const EdgeInsets.symmetric(horizontal: 5),
                width: current ? 28 : 8,
                height: 8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  gradient: active || current
                      ? const LinearGradient(
                      colors: [_primary, _purple])
                      : null,
                  color: active || current ? null : _activeColor,
                  boxShadow: current
                      ? [
                    BoxShadow(
                        color: _primary.withOpacity(0.4),
                        blurRadius: 8,
                        offset: const Offset(0, 2))
                  ]
                      : null,
                ),
              );
            }),
          ),

          const SizedBox(height: 24),

          // ── Mystic steps ─────────────────────────────────────────────
          ...[
            (0, StringConstants.analyzingDreamSymbols.tr),
            (1, StringConstants.connectingSpiritualPatterns.tr),
            (2, StringConstants.craftingInterpretation.tr),
          ].map(
                (step) => AnimatedOpacity(
              duration: const Duration(milliseconds: 500),
              opacity: phase > step.$1 ? 1.0 : 0.3,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: phase > step.$1
                            ? _primary.withOpacity(0.15)
                            : Colors.transparent,
                      ),
                      child: phase > step.$1
                          ? const Icon(Icons.check,
                          size: 12, color: _primary)
                          : null,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      step.$2,
                      style: TextStyle(
                        color: phase > step.$1
                            ? _primary
                            : _grey.withOpacity(0.5),
                        fontSize: 12.5,
                        fontWeight: phase > step.$1
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Dashed circle painter for orb ring ─────────────────────────────────────────
class _DashedCirclePainter extends CustomPainter {
  final Color color;
  const _DashedCirclePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    const dashCount = 24;
    const gapRatio = 0.4;
    final r = size.width / 2;
    final center = Offset(r, r);
    const totalAngle = 2 * math.pi;
    final dashAngle = totalAngle / dashCount * (1 - gapRatio);
    final gapAngle = totalAngle / dashCount * gapRatio;

    for (int i = 0; i < dashCount; i++) {
      final startAngle = i * (dashAngle + gapAngle);
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: r - 2),
        startAngle,
        dashAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_DashedCirclePainter old) => old.color != color;
}

// ── Decorative Background ───────────────────────────────────────────────────────
class _DecorativeBackground extends StatelessWidget {
  const _DecorativeBackground();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _BlobPainter(),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              Color(0xFFFFFBED),
              Color(0xFFFFF5F9),
              Color(0xFFFAF0FF),
              Color(0xFFFFFBED),
            ],
            stops: [0.0, 0.3, 0.7, 1.0],
          ),
        ),
      ),
    );
  }
}

class _BlobPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    paint.color = const Color(0xFFBD00DA).withOpacity(0.06);
    canvas.drawCircle(
        Offset(size.width * 0.88, size.height * 0.10), size.width * 0.45, paint);

    paint.color = const Color(0xFF9810FA).withOpacity(0.05);
    canvas.drawCircle(
        Offset(size.width * 0.12, size.height * 0.80), size.width * 0.40, paint);

    paint.color = const Color(0xFFFCF1D3).withOpacity(0.55);
    canvas.drawCircle(
        Offset(size.width * 0.50, size.height * 0.46), size.width * 0.55, paint);

    paint.color = const Color(0xFFBD00DA).withOpacity(0.12);
    for (final pos in [
      [0.08, 0.18], [0.25, 0.07], [0.72, 0.04],
      [0.93, 0.30], [0.85, 0.65], [0.15, 0.72], [0.42, 0.90],
    ]) {
      canvas.drawCircle(
          Offset(size.width * pos[0], size.height * pos[1]), 3.5, paint);
    }
  }

  @override
  bool shouldRepaint(_BlobPainter old) => false;
}
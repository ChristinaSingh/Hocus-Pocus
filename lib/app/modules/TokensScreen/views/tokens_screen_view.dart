import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shimmer/shimmer.dart';

import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../data/apis/api_models/token_models.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/string_constants.dart';
import '../controllers/tokens_screen_controller.dart';

String _formatCurrencyAmount({required double amount, String? currencyCode}) {
  final code = (currencyCode == null || currencyCode.trim().isEmpty)
      ? 'USD'
      : currencyCode.trim().toUpperCase();

  final locale = Get.locale == null
      ? null
      : '${Get.locale!.languageCode}_${Get.locale!.countryCode ?? ''}'
            .replaceAll(RegExp(r'_$'), '');

  try {
    return NumberFormat.simpleCurrency(
      name: code,
      locale: locale,
    ).format(amount);
  } catch (_) {
    try {
      return NumberFormat.simpleCurrency(name: code).format(amount);
    } catch (_) {
      final decimals = amount % 1 == 0 ? 0 : 2;
      return '$code ${amount.toStringAsFixed(decimals)}';
    }
  }
}

class TokensScreenView extends GetView<TokensScreenController> {
  const TokensScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.lazyPut<TokensScreenController>(() => TokensScreenController());
    return Scaffold(
      backgroundColor: const Color(0xfffffbed),
      body: SafeArea(
        child: RefreshIndicator(
          color: const Color(0xffBD00DA),
          onRefresh: controller.loadStore,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),

                  // ── Header ─────────────────────────────────────────────
                  Text(
                    StringConstants.tokens.tr,
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    StringConstants.tokensSubtitle.tr,
                    style: const TextStyle(fontSize: 13, color: Colors.black54),
                  ),

                  const SizedBox(height: 24),

                  // ── Available Tokens Card ──────────────────────────────
                  Obx(
                    () => controller.isLoading.value
                        ? _shimmerBox(context, height: 181)
                        : AvailableTokensCard(
                            tokens: controller.availableTokens.value,
                            expiresAt: controller.expiresAt.value,
                          ),
                  ),

                  const SizedBox(height: 28),

                  if (Platform.isAndroid) ...[
                    // ── Earn Tokens ────────────────────────────────────────
                    _sectionTitle(StringConstants.earnTokens.tr),
                    const SizedBox(height: 12),

                    Obx(
                      () => controller.isLoading.value
                          ? _shimmerBox(context, height: 141)
                          : WatchAdCard(
                              onWatch: controller.watchAd,
                              isWatching: controller.isWatchingAd.value,
                              isAdLoading: controller.isAdLoading.value,
                            ),
                    ),

                    const SizedBox(height: 28),
                  ],

                  // ── Buy Tokens ─────────────────────────────────────────
                  _sectionTitle(StringConstants.buyTokens.tr),
                  const SizedBox(height: 12),

                  Obx(() {
                    if (controller.isLoading.value) {
                      return Column(
                        children: List.generate(
                          3,
                          (_) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _shimmerBox(context, height: 96),
                          ),
                        ),
                      );
                    }
                    return Column(
                      children: controller.tokenPackages.map((pack) {
                        return Obx(
                          () => TokenPackageCard(
                            package: pack,
                            isPurchasing:
                                controller.purchasingPackageId.value == pack.id,
                            isAnyPurchasing: controller.isPurchasing.value,
                            onPurchase: () => controller.purchaseTokens(pack),
                          ),
                        );
                      }).toList(),
                    );
                  }),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) => Text(
    text,
    style: const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: Colors.black,
    ),
  );

  Widget _shimmerBox(BuildContext context, {required double height}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: double.infinity,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    );
  }
}

// ── Available Tokens Card ──────────────────────────────────────────────────────
class AvailableTokensCard extends StatelessWidget {
  final int tokens;
  final String expiresAt;

  const AvailableTokensCard({
    super.key,
    required this.tokens,
    required this.expiresAt,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: ResponsiveSize.height(context, 181.px),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/img_token_bg_card.png',
              width: double.infinity,
              height: ResponsiveSize.height(context, 181.px),
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      '$tokens',
                      style: const TextStyle(
                        fontSize: 56,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Image.asset(
                      'assets/images/img_after_token_count.png',
                      width: 36,
                      height: 36,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  StringConstants.availableTokens.tr,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (expiresAt.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    '${StringConstants.validUntil.tr} ${_formatDate(expiresAt)}',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.white.withOpacity(0.7),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(String iso) {
    try {
      final dt = DateTime.parse(iso);
      return '${dt.day}/${dt.month}/${dt.year}';
    } catch (_) {
      return '';
    }
  }
}

// ── Watch Ad Card ──────────────────────────────────────────────────────────────
class WatchAdCard extends StatelessWidget {
  final VoidCallback onWatch;
  final bool isWatching;
  final bool isAdLoading;

  const WatchAdCard({
    super.key,
    required this.onWatch,
    required this.isWatching,
    this.isAdLoading = false,
  });

  bool get _isBusy => isWatching || isAdLoading;

  String get _buttonLabel {
    if (isAdLoading) return StringConstants.loadingAd.tr;
    if (isWatching) return StringConstants.showingAd.tr;
    return StringConstants.watchNow.tr;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: ResponsiveSize.height(context, 150.px),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/img_watch_add_bg_token.png',
              width: double.infinity,
              height: ResponsiveSize.height(context, 141.px),
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          StringConstants.watchAd.tr,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              StringConstants.getFreeTokens.tr,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Text('⭐', style: TextStyle(fontSize: 13)),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // ── Watch Now button ─────────────────────────────
                        GestureDetector(
                          onTap: _isBusy ? null : onWatch,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 9,
                            ),
                            decoration: BoxDecoration(
                              color: _isBusy
                                  ? Colors.white.withOpacity(0.5)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (_isBusy) ...[
                                  const SizedBox(
                                    width: 10,
                                    height: 10,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 1.5,
                                      color: Color(0xffBD00DA),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                ],
                                Text(
                                  _buttonLabel,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: _isBusy
                                        ? const Color(
                                            0xffBD00DA,
                                          ).withOpacity(0.5)
                                        : const Color(0xffBD00DA),
                                  ),
                                ),
                                if (!_isBusy) ...[
                                  const SizedBox(width: 8),
                                  Container(
                                    width: 15,
                                    height: 15,
                                    decoration: const BoxDecoration(
                                      color: Color(0xffBD00DA),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.play_arrow_rounded,
                                      color: Colors.white,
                                      size: 16,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  CommonWidgets.appIcons(
                    assetName: IconConstants.icChakra,
                    width: 72.px,
                    height: 72.px,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Token Package Card ─────────────────────────────────────────────────────────
class TokenPackageCard extends StatelessWidget {
  final TokenPackage package;
  final bool isPurchasing;
  final bool isAnyPurchasing;
  final VoidCallback onPurchase;

  const TokenPackageCard({
    super.key,
    required this.package,
    required this.isPurchasing,
    required this.isAnyPurchasing,
    required this.onPurchase,
  });

  @override
  Widget build(BuildContext context) {
    final isPopular = package.popular == true;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Stack(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isPopular
                    ? const Color(0xffBD00DA).withOpacity(0.5)
                    : Colors.transparent,
                width: isPopular ? 2 : 0,
              ),
              boxShadow: [
                BoxShadow(
                  color: isPopular
                      ? const Color(0xffBD00DA).withOpacity(0.12)
                      : Colors.black.withOpacity(0.05),
                  blurRadius: isPopular ? 16 : 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color(0xFF00AAB3).withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: CommonWidgets.appIcons(
                      assetName: IconConstants.icChakra,
                      height: 32.px,
                      width: 32.px,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        package.name ?? '',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            '${package.tokens} ${StringConstants.tokensSuffix.tr}',
                            style: const TextStyle(
                              fontSize: 10,
                              color: Color(0xffADA4A5),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '≈ ${package.tokens} ${StringConstants.readingsSuffix.tr}',
                            style: const TextStyle(
                              fontSize: 10,
                              color: Color(0xffBD00DA),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: isAnyPurchasing ? null : onPurchase,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: isAnyPurchasing
                            ? [
                                const Color(0xffBD00DA).withOpacity(0.4),
                                const Color(0xff9800B5).withOpacity(0.4),
                              ]
                            : [
                                const Color(0xffBD00DA),
                                const Color(0xff9800B5),
                              ],
                      ),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: isAnyPurchasing
                          ? []
                          : [
                              BoxShadow(
                                color: const Color(0xffBD00DA).withOpacity(0.3),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                    ),
                    child: isPurchasing
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            _formatCurrencyAmount(
                              amount: package.price ?? 0,
                              currencyCode: package.currency,
                            ),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
          if (isPopular)
            Positioned(
              top: -1,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xffBD00DA), Color(0xff9800B5)],
                  ),
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(10),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xffBD00DA).withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Text(
                  StringConstants.mostPopular.tr,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ── Payment Success Bottom Sheet ───────────────────────────────────────────────
class PaymentSuccessSheet extends StatefulWidget {
  final TokenPackage package;
  const PaymentSuccessSheet({super.key, required this.package});

  @override
  State<PaymentSuccessSheet> createState() => PaymentSuccessSheetState();
}

class PaymentSuccessSheetState extends State<PaymentSuccessSheet>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _particleController;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();

    _scaleAnim = CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    );
    _scaleController.forward();
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      decoration: const BoxDecoration(
        color: Color(0xfffffbed),
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Stack(
        children: [
          AnimatedBuilder(
            animation: _particleController,
            builder: (context, _) {
              return CustomPaint(
                painter: _ParticlePainter(_particleController.value),
                size: Size(
                  MediaQuery.of(context).size.width,
                  MediaQuery.of(context).size.height * 0.6,
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ScaleTransition(
                  scale: _scaleAnim,
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [Color(0xffBD00DA), Color(0xff9800B5)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xffBD00DA).withOpacity(0.4),
                          blurRadius: 24,
                          spreadRadius: 4,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      color: Colors.white,
                      size: 56,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  StringConstants.paymentSuccessful.tr,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF1A0033),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xffBD00DA).withOpacity(0.08),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xffBD00DA).withOpacity(0.2),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('✨', style: TextStyle(fontSize: 22)),
                      const SizedBox(width: 10),
                      Text(
                        '+${widget.package.tokens} ${StringConstants.tokensAddedSuffix.tr}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Color(0xffBD00DA),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  '${widget.package.name} • ${_formatCurrencyAmount(amount: widget.package.price ?? 0, currencyCode: widget.package.currency)}',
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Get.back(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffBD00DA),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      StringConstants.startReading.tr,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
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
}

// ── Payment Pending Bottom Sheet ───────────────────────────────────────────────
class PaymentPendingSheet extends StatelessWidget {
  final TokenPackage package;
  const PaymentPendingSheet({super.key, required this.package});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.45,
      decoration: const BoxDecoration(
        color: Color(0xfffffbed),
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.orange.withOpacity(0.12),
              ),
              child: const Center(
                child: Text('⏳', style: TextStyle(fontSize: 40)),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              StringConstants.paymentProcessing.tr,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A0033),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              StringConstants.paymentPendingMsg.trParams({
                'name': package.name ?? '',
              }),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.grey,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.back(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffBD00DA),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  StringConstants.gotIt.tr,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Particle Painter ───────────────────────────────────────────────────────────
class _ParticlePainter extends CustomPainter {
  final double progress;
  static final _rng = math.Random(42);
  static final _particles = List.generate(
    20,
    (_) => [
      _rng.nextDouble(),
      _rng.nextDouble(),
      _rng.nextDouble(),
      _rng.nextDouble(),
      _rng.nextDouble(),
    ],
  );

  _ParticlePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in _particles) {
      final x = p[0] * size.width;
      const yStart = -20.0;
      final yEnd = size.height + 20;
      final y = yStart + (yEnd - yStart) * ((progress + p[3]) % 1.0);
      final radius = 3 + p[2] * 5;
      final color = HSVColor.fromAHSV(
        0.6,
        (p[4] * 360 + 270) % 360,
        0.8,
        0.9,
      ).toColor();
      canvas.drawCircle(Offset(x, y), radius, Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(_ParticlePainter old) => old.progress != progress;
}

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/colors.dart';
import '../../../data/apis/api_constants/api_url_constants.dart';
import '../../../data/apis/api_methods/auth_service.dart';
import '../../../data/apis/api_models/get_tarot_data_for_selction.dart';
import '../../../data/apis/api_models/home_data_model.dart';
import '../../../data/apis/api_models/tarot_reading_model.dart';
import '../../../data/constants/string_constants.dart';
import '../../../routes/app_pages.dart';

class TarotFortuneController extends GetxController
    with GetSingleTickerProviderStateMixin {

  final count = 0.obs;
  final AuthService _service = AuthService();

  // ── Arguments from Home ────────────────────────────────────────────────────
  late final int categoryId;
  late final Categories? category;

  // ── State ──────────────────────────────────────────────────────────────────
  final selectedCardIndices = <int>[].obs;
  final isShuffling = false.obs;
  final showShuffleMessage = true.obs;
  final isLoadingDeck = true.obs;
  final isSubmittingReading = false.obs;
  final deckError = ''.obs;

  // Deck data from API
  final deckCards = <DeckCard>[].obs;
  final totalCards = 0.obs;

  // Question for reading
  final questionController = TextEditingController();

  static const int maxSelectable = 6;

  late AnimationController shuffleController;

  // Gradient colors for card backs (fallback when no image)
  final List<List<Color>> _gradientPalette = const [
    [Color(0xFF6A0DAD), Color(0xFF9B4DCA)],
    [Color(0xFF1A1A3E), Color(0xFF3D2F6B)],
    [Color(0xFF0D3B6E), Color(0xFF1A6EA8)],
    [Color(0xFF1B5E20), Color(0xFF388E3C)],
    [Color(0xFF7B1F1F), Color(0xFFBF360C)],
    [Color(0xFF880E4F), Color(0xFFE91E8C)],
    [Color(0xFF1A237E), Color(0xFF283593)],
    [Color(0xFF4A148C), Color(0xFF7B1FA2)],
    [Color(0xFF263238), Color(0xFF455A64)],
    [Color(0xFF004D40), Color(0xFF00796B)],
    [Color(0xFF33691E), Color(0xFF689F38)],
    [Color(0xFF827717), Color(0xFFAFB42B)],
  ];

  @override
  void onInit() {
    super.onInit();

    // Extract arguments
    final args = Get.arguments;
    categoryId = args?['categoryId'] ?? 1;
    category = args?['category'];

    debugPrint('═══ Tarot Fortune ═══');
    debugPrint('Category ID: $categoryId');
    debugPrint('Category Name: ${category?.name}');

    shuffleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    // Fetch deck from API
    fetchDeck();
  }

  // ══════════════════════════════════════════════════════════════════════════
  // FETCH DECK — GET /tarot/deck/{categoryId}
  // ══════════════════════════════════════════════════════════════════════════

  Future<void> fetchDeck() async {
    try {
      isLoadingDeck.value = true;
      deckError.value = '';

      final result = await _service.getTarotDeck(categoryId);

      if (result.status == 1 && result.cards != null) {
        deckCards.value = result.cards!;
        totalCards.value = result.totalCards ?? result.cards!.length;

        await Future.delayed(const Duration(milliseconds: 300));
        shuffleCards();
      } else {
        deckError.value = result.message ?? StringConstants.failedToGetReading.tr;
      }
    } catch (e) {
      final message = e.toString();

      // Handle incomplete profile (403)
      if (message.contains('403')) {
        isLoadingDeck.value = false;
        _showCompleteProfileDialog();
        return;
      }

      deckError.value = message;
      debugPrint('Deck fetch error: $e');
    } finally {
      isLoadingDeck.value = false;
    }
  }

  void _showCompleteProfileDialog() {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: const Color(0xfffffbed),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xffBD00DA).withOpacity(0.1),
                ),
                child: const Center(
                  child: Text('🧙', style: TextStyle(fontSize: 36)),
                ),
              ),
              const SizedBox(height: 16),

              // Title
              Text(
                StringConstants.completeYourProfile.tr,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1A0033),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),

              // Subtitle
              Text(
                StringConstants.completeProfileMessage.tr,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black87,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              // Update Profile button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.back();
                    Get.back();
                    Get.toNamed(Routes.UPDATE_PROFILE);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffBD00DA),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    elevation: 0,
                  ),
                  child: Text(
                    StringConstants.updateProfile.tr,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Cancel button
              TextButton(
                onPressed: () {
                  Get.back();
                  Get.back();
                },
                child: Text(
                  StringConstants.maybeLater.tr,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // SHUFFLE
  // ══════════════════════════════════════════════════════════════════════════

  Future<void> shuffleCards() async {
    if (isShuffling.value) return;
    isShuffling.value = true;
    selectedCardIndices.clear();
    showShuffleMessage.value = false;

    await shuffleController.forward(from: 0);
    await Future.delayed(const Duration(milliseconds: 200));

    // Shuffle the deck
    deckCards.shuffle(math.Random());

    await shuffleController.reverse();

    isShuffling.value = false;
    showShuffleMessage.value = true;
  }

  // ══════════════════════════════════════════════════════════════════════════
  // SELECT CARD
  // ══════════════════════════════════════════════════════════════════════════

  void selectCard(int index) {
    if (isShuffling.value) return;

    if (selectedCardIndices.contains(index)) {
      selectedCardIndices.remove(index);
    } else {
      if (selectedCardIndices.length >= maxSelectable) {
        Get.snackbar(
          StringConstants.maximumReached.tr,
          StringConstants.canOnlySelectCards.tr.replaceAll('@count', '$maxSelectable'),
          backgroundColor: primaryColor,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(20),
          borderRadius: 12,
          duration: const Duration(seconds: 2),
        );
        return;
      }
      selectedCardIndices.add(index);
    }
  }

  bool isSelected(int index) => selectedCardIndices.contains(index);

  int? getSelectionNumber(int index) {
    if (!selectedCardIndices.contains(index)) return null;
    return selectedCardIndices.indexOf(index) + 1;
  }

  // ══════════════════════════════════════════════════════════════════════════
  // GET GRADIENT FOR CARD INDEX
  // ══════════════════════════════════════════════════════════════════════════

  List<Color> getGradient(int index) {
    return _gradientPalette[index % _gradientPalette.length];
  }

  // ══════════════════════════════════════════════════════════════════════════
  // GET FULL IMAGE URL
  // ══════════════════════════════════════════════════════════════════════════

  String getCardImageUrl(DeckCard card) {
    if (card.backImage == null || card.backImage!.isEmpty) return '';
    if (card.backImage!.startsWith('http')) return card.backImage!;
    return '${ApiUrlConstants.imageBaseUrl}${card.backImage}';
  }

  // ══════════════════════════════════════════════════════════════════════════
  // CONTINUE — Show question dialog, then submit reading
  // ══════════════════════════════════════════════════════════════════════════

  void onContinuePressed() {
    if (selectedCardIndices.length != maxSelectable) {
      Get.snackbar(
        StringConstants.selectionRequired.tr,
        StringConstants.pleaseSelectAtLeastOneCard.tr,
        backgroundColor: primaryColor,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(20),
        borderRadius: 12,
      );
      return;
    }

    // Show question dialog
    _showQuestionDialog();
  }

  void _showQuestionDialog() {
    questionController.clear();

    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: const Color(0xfffffbed),
        title: Row(
          children: [
            const Text('🔮', style: TextStyle(fontSize: 24)),
            const SizedBox(width: 8),
            Text(
              StringConstants.askYourQuestion.tr,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xffBD00DA),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              StringConstants.whatWouldCardsReveal.tr,
              style: const TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: questionController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: StringConstants.typeYourQuestionHere.tr,
                hintStyle: TextStyle(color: Colors.grey[400]),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: Color(0xffBD00DA),
                    width: 2,
                  ),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              StringConstants.cancel.tr,
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          Obx(() => ElevatedButton(
            onPressed: isSubmittingReading.value
                ? null
                : () {
              if (questionController.text.trim().isEmpty) {
                Get.snackbar(
                  StringConstants.questionRequired.tr,
                  StringConstants.pleaseEnterYourQuestion.tr,
                  backgroundColor: Colors.red.shade100,
                  colorText: Colors.red.shade900,
                  snackPosition: SnackPosition.BOTTOM,
                  margin: const EdgeInsets.all(16),
                );
                return;
              }
              Get.back();
              _submitReading();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xffBD00DA),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
            ),
            child: isSubmittingReading.value
                ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
                : Text(
              StringConstants.reveal.tr,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          )),
        ],
      ),
      barrierDismissible: false,
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // SUBMIT READING — POST /tarot/reading
  // ══════════════════════════════════════════════════════════════════════════

  Future<void> _submitReading() async {
    try {
      isSubmittingReading.value = true;

      // Build selected_positions string from positions
      final selectedPositions = selectedCardIndices
          .map((index) => deckCards[index].position.toString())
          .join(',');

      debugPrint('═══ Submitting Reading ═══');
      debugPrint('Category ID: $categoryId');
      debugPrint('Question: ${questionController.text.trim()}');
      debugPrint('Selected Positions: $selectedPositions');

      final result = await _service.postTarotReading(
        categoryId: categoryId,
        question: questionController.text.trim(),
        selectedPositions: selectedPositions,
        useAiInterpretation: true,
      );

      if (result.status == 1 && result.reading != null) {
        debugPrint('Reading success! ID: ${result.reading!.id}');
        debugPrint('Remaining tokens: ${result.remainingTokens}');

        // Show result bottom sheet
        _showReadingResult(result);
      } else {
        Get.snackbar(
          StringConstants.error.tr,
          StringConstants.failedToGetReading.tr,
          backgroundColor: Colors.red.shade100,
          colorText: Colors.red.shade900,
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
        );
      }
    } catch (e) {
      debugPrint('Reading error: $e');
      Get.snackbar(
        StringConstants.error.tr,
        e.toString().replaceAll('Exception: ', ''),
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    } finally {
      isSubmittingReading.value = false;
    }
  }

  // ══════════════════════════════════════════════════════════════════════════
  // SHOW READING RESULT
  // ══════════════════════════════════════════════════════════════════════════

  void _showReadingResult(TarotReadingModel result) {
    Get.bottomSheet(
      TarotReadingResultSheet(
        reading: result.reading!,
        remainingTokens: result.remainingTokens ?? 0,
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      isDismissible: false,
      enableDrag: false,
    );
  }

  @override
  void onClose() {
    shuffleController.dispose();
    questionController.dispose();
    super.onClose();
  }

  void increment() => count.value++;
}

// ══════════════════════════════════════════════════════════════════════════════
// READING RESULT BOTTOM SHEET
// ══════════════════════════════════════════════════════════════════════════════

class TarotReadingResultSheet extends StatefulWidget {
  final ReadingData reading;
  final int remainingTokens;

  const TarotReadingResultSheet({
    super.key,
    required this.reading,
    required this.remainingTokens,
  });

  @override
  State<TarotReadingResultSheet> createState() => _TarotReadingResultSheetState();
}

class _TarotReadingResultSheetState extends State<TarotReadingResultSheet>
    with TickerProviderStateMixin {
  int _currentCardIndex = 0;
  bool _showFullReading = false;
  bool _isFlipped = false;
  bool _showDetails = false;

  late AnimationController _flipController;
  late AnimationController _entryController;
  late Animation<double> _flipAnim;
  late Animation<double> _entryAnim;

  @override
  void initState() {
    super.initState();
    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _flipAnim = CurvedAnimation(parent: _flipController, curve: Curves.easeInOut);
    _entryAnim = CurvedAnimation(parent: _entryController, curve: Curves.easeOut);
    _entryController.forward();
  }

  @override
  void dispose() {
    _flipController.dispose();
    _entryController.dispose();
    super.dispose();
  }

  void _revealCard() {
    if (_isFlipped) return;
    _flipController.forward();
    Future.delayed(const Duration(milliseconds: 350), () {
      if (mounted) setState(() { _isFlipped = true; _showDetails = false; });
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
      _entryController.forward(from: 0);
    } else {
      setState(() => _showFullReading = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cards = widget.reading.cards ?? [];
    return Container(
      height: MediaQuery.of(context).size.height * 0.94,
      decoration: const BoxDecoration(
        color: Color(0xFFFFF8F0),
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: _showFullReading
          ? _buildFullReadingView(cards)
          : _buildCardRevealView(cards),
    );
  }

  // ── CARD REVEAL VIEW ────────────────────────────────────────────────────────
  Widget _buildCardRevealView(List<ReadingCard> cards) {
    if (cards.isEmpty) return Center(child: Text(StringConstants.noCards.tr));
    final card = cards[_currentCardIndex];
    final isLast = _currentCardIndex == cards.length - 1;

    return Column(
      children: [
        _buildHandle(),
        _buildQuestionBadge(),
        _buildProgressRow(cards.length),
        const SizedBox(height: 8),

        // Main card area
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: _isFlipped
                ? _buildRevealedCardFull(card)
                : _buildFlipCard(card),
          ),
        ),

        // Bottom action
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          child: _isFlipped
              ? _buildNextButton(isLast)
              : _buildTapHint(),
        ),

        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildHandle() => Column(children: [
    const SizedBox(height: 12),
    Container(
      width: 44, height: 5,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(3),
      ),
    ),
    const SizedBox(height: 12),
  ]);

  Widget _buildQuestionBadge() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 24),
    child: Container(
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
  );

  Widget _buildProgressRow(int total) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '${StringConstants.cardOf.tr} ${_currentCardIndex + 1} ${StringConstants.ofText.tr} $total',
          style: const TextStyle(
            fontSize: 13,
            color: Color(0xffBD00DA),
            fontWeight: FontWeight.w700,
          ),
        ),
        Row(
          children: List.generate(total, (i) => AnimatedContainer(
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
          )),
        ),
      ],
    ),
  );

  // ── Flip card (face down — tap to reveal) ───────────────────────────────────
  Widget _buildFlipCard(ReadingCard card) {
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

  // Face-down card back
  Widget _buildCardBack(ReadingCard card) {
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
      child: Stack(
        children: [
          // Decorative pattern
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: CustomPaint(painter: _CardPatternPainter()),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 90, height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
                    color: Colors.white.withOpacity(0.1),
                  ),
                  child: const Center(
                    child: Text('✨', style: TextStyle(fontSize: 44)),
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
                  child: Text(
                    StringConstants.tapToReveal.tr,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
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

  // Face-up card front (shown during flip, before details expand)
  Widget _buildCardFront(ReadingCard card) {
    final imageUrl = card.cardImageUrl;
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
      child: imageUrl.isNotEmpty
          ? ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Image.network(
          imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _buildFallbackCardFace(card),
          loadingBuilder: (_, child, progress) {
            if (progress == null) return child;
            return Center(
              child: CircularProgressIndicator(
                value: progress.expectedTotalBytes != null
                    ? progress.cumulativeBytesLoaded / progress.expectedTotalBytes!
                    : null,
                color: const Color(0xffBD00DA),
              ),
            );
          },
        ),
      )
          : _buildFallbackCardFace(card),
    );
  }

  Widget _buildFallbackCardFace(ReadingCard card) {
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
              style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // ── Full revealed card with all info ────────────────────────────────────────
  Widget _buildRevealedCardFull(ReadingCard card) {
    final imageUrl = card.cardImageUrl;
    return AnimatedOpacity(
      opacity: _showDetails ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 400),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // Card image — large and prominent
            Container(
              height: 260,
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
                child: imageUrl.isNotEmpty
                    ? Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _buildFallbackCardFace(card),
                )
                    : _buildFallbackCardFace(card),
              ),
            ),
            const SizedBox(height: 16),

            // Card name + position
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    card.cardName ?? '',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF1A0033),
                    ),
                  ),
                ),
                if (card.isReversed == true) ...[
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.red.withOpacity(0.3)),
                    ),
                    child: Text(
                      StringConstants.reversed.tr,
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 6),
            if (card.positionMeaning != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: const Color(0xffBD00DA).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  '${StringConstants.position.tr}: ${card.positionMeaning}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xffBD00DA),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            const SizedBox(height: 16),

            // Description
            if (card.description != null && card.description!.isNotEmpty)
              _buildInfoSection('📜', StringConstants.description.tr, card.description!),

            const SizedBox(height: 12),

            // Meaning used
            if (card.meaning != null && card.meaning!.isNotEmpty)
              _buildInfoSection(
                card.isReversed == true ? '🔄' : '⬆️',
                card.isReversed == true ? StringConstants.reversedMeaning.tr : StringConstants.uprightMeaning.tr,
                card.meaning!,
                highlight: true,
              ),

            const SizedBox(height: 12),

            // Keywords
            if (card.keywords != null && card.keywords!.isNotEmpty) ...[
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  StringConstants.keywords.tr,
                  style: const TextStyle(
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
                children: card.keywords!.map((k) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xffBD00DA).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xffBD00DA).withOpacity(0.3)),
                  ),
                  child: Text(
                    k,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xffBD00DA),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )).toList(),
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection(String emoji, String title, String content, {bool highlight = false}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: highlight
            ? const Color(0xffBD00DA).withOpacity(0.07)
            : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: highlight
              ? const Color(0xffBD00DA).withOpacity(0.25)
              : Colors.grey.withOpacity(0.15),
        ),
        boxShadow: [
          if (!highlight)
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 14)),
              const SizedBox(width: 6),
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: highlight ? const Color(0xffBD00DA) : const Color(0xFF333333),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: TextStyle(
              fontSize: 13,
              color: highlight ? const Color(0xFF330050) : const Color(0xFF444444),
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTapHint() => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const Text('👇 ', style: TextStyle(fontSize: 16)),
      Text(
        StringConstants.tapToReveal.tr,
        style: const TextStyle(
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
          isLast ? StringConstants.viewFullReading.tr : StringConstants.nextCard.tr,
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

  // ── FULL READING VIEW ────────────────────────────────────────────────────────
  Widget _buildFullReadingView(List<ReadingCard> cards) {
    return Column(
      children: [
        _buildHandle(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            StringConstants.completeReading.tr,
            style: const TextStyle(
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
              '${StringConstants.remainingTokens.tr}: ${widget.remainingTokens}',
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
                // Horizontal card scroll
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
                                    ? Image.network(url, fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => _miniCardFallback())
                                    : _miniCardFallback(),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              c.cardName ?? '',
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w600, color: Color(0xFF333333)),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),

                // AI Interpretation
                if (widget.reading.interpretation != null &&
                    widget.reading.interpretation!.isNotEmpty) ...[
                  Text(
                    StringConstants.fullInterpretation.tr,
                    style: const TextStyle(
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

                // Cards detail list
                Text(
                  StringConstants.yourCards.tr,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF1A0033),
                  ),
                ),
                const SizedBox(height: 12),
                ...cards.map((c) => _buildCardSummaryTile(c)),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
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
              child: Center(
                child: Text(
                  StringConstants.done.tr,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _miniCardFallback() => Container(
    color: const Color(0xFF4A0080),
    child: const Center(child: Text('🌟', style: TextStyle(fontSize: 20))),
  );

  Widget _buildCardSummaryTile(ReadingCard card) {
    final imageUrl = card.cardImageUrl;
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
          // Card image
          ClipRRect(
            borderRadius: BorderRadius.circular(0),
            child: SizedBox(
              width: 80,
              height: 141,
              child: imageUrl.isNotEmpty
                  ? Image.network(
                imageUrl,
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
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        card.cardName ?? '',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1A0033),
                        ),
                      ),
                    ),
                    if (card.isReversed == true) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          StringConstants.reversed.tr,
                          style: const TextStyle(color: Colors.red, fontSize: 9, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ],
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
                      children: card.keywords!.take(4).map((k) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xffBD00DA).withOpacity(0.08),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(k, style: const TextStyle(fontSize: 10, color: Color(0xffBD00DA))),
                      )).toList(),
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

// ── Mystical pattern painter for card back ─────────────────────────────────────
class _CardPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.06)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    // Concentric decorative circles
    for (int i = 1; i <= 6; i++) {
      canvas.drawCircle(
        Offset(size.width / 2, size.height / 2),
        i * (size.width * 0.12),
        paint,
      );
    }

    // Corner stars
    final starPaint = Paint()
      ..color = Colors.white.withOpacity(0.08)
      ..style = PaintingStyle.fill;
    for (final offset in [
      Offset(size.width * 0.15, size.height * 0.1),
      Offset(size.width * 0.85, size.height * 0.1),
      Offset(size.width * 0.15, size.height * 0.9),
      Offset(size.width * 0.85, size.height * 0.9),
    ]) {
      canvas.drawCircle(offset, 8, starPaint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
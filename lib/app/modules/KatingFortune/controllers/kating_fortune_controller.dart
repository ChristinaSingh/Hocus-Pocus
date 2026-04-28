import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/colors.dart';
import '../../../data/apis/api_methods/auth_service.dart';
import '../../../data/apis/api_models/home_data_model.dart';
import '../../../data/apis/api_models/katrina_deck_model.dart';
import '../../../data/constants/string_constants.dart';
import '../../../routes/app_pages.dart';
import '../views/kating_fortune_view.dart';

class KatingFortuneController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final AuthService _service = AuthService();
  final count = 0.obs;

  late final int categoryId;
  late final Categories? category;

  final deckCards = <KatrinaCard>[].obs;
  final selectedCardIndices = <int>[].obs;
  final isLoadingDeck = true.obs;
  final isShuffling = false.obs;
  final showShuffleMessage = true.obs;
  final isSubmitting = false.obs;
  final deckError = ''.obs;
  final totalCards = 0.obs;

  final questionController = TextEditingController();

  static const int maxSelectable = 5;

  late AnimationController shuffleController;

  final List<List<Color>> _gradientPalette = const [
    [Color(0xFF6A0DAD), Color(0xFF9B4DCA)],
    [Color(0xFF1A1A3E), Color(0xFF3D2F6B)],
    [Color(0xFF0D3B6E), Color(0xFF1A6EA8)],
    [Color(0xFF4A148C), Color(0xFF7B1FA2)],
    [Color(0xFF880E4F), Color(0xFFE91E8C)],
    [Color(0xFF1A237E), Color(0xFF283593)],
  ];

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    categoryId = args?['categoryId'] ?? 3;
    category = args?['category'];

    shuffleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    fetchDeck();
  }

  Future<void> fetchDeck() async {
    try {
      isLoadingDeck.value = true;
      deckError.value = '';
      final result = await _service.getKatrinaDeck();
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

      if (message.contains('403')) {
        deckError.value = StringConstants.completeProfileKatrina.tr;
        isLoadingDeck.value = false;
        _showCompleteProfileDialog();
        return;
      }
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

              Text(
                StringConstants.completeProfileKatrina.tr,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black87,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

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

  Future<void> shuffleCards() async {
    if (isShuffling.value) return;
    isShuffling.value = true;
    selectedCardIndices.clear();
    showShuffleMessage.value = false;
    await shuffleController.forward(from: 0);
    await Future.delayed(const Duration(milliseconds: 200));
    deckCards.shuffle(math.Random());
    await shuffleController.reverse();
    isShuffling.value = false;
    showShuffleMessage.value = true;
  }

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

  List<Color> getGradient(int index) =>
      _gradientPalette[index % _gradientPalette.length];

  String getCardBackUrl(KatrinaCard card) => card.backImageUrl;

  void onContinuePressed() {
    if (selectedCardIndices.isEmpty) {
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
              StringConstants.whatWouldKatrinaReveal.tr,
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
          Obx(
                () => ElevatedButton(
              onPressed: isSubmitting.value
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
              child: isSubmitting.value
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
            ),
          ),
        ],
      ),
      barrierDismissible: false,
    );
  }

  Future<void> _submitReading() async {
    try {
      isSubmitting.value = true;
      final selectedPositions = selectedCardIndices
          .map((index) => deckCards[index].position.toString())
          .join(',');

      final result = await _service.postKatrinaReading(
        categoryId: categoryId,
        question: questionController.text.trim(),
        selectedPositions: selectedPositions,
      );

      if (result.status == 1 && result.reading != null) {
        Get.bottomSheet(
          KatrinaReadingResultSheet(
            reading: result.reading!,
            remainingTokens: result.remainingTokens ?? 0,
          ),
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          isDismissible: false,
          enableDrag: false,
        );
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
      Get.snackbar(
        StringConstants.error.tr,
        e.toString().replaceAll('Exception: ', ''),
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  @override
  void onClose() {
    shuffleController.dispose();
    questionController.dispose();
    super.onClose();
  }

  void increment() => count.value++;
}
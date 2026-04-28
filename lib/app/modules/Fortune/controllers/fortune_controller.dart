import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hocus_pocus/app/routes/app_pages.dart';

import '../../../common/colors.dart' as AppColors;
import '../../../data/apis/api_models/coffee_reading_model.dart';
import '../../../data/constants/string_constants.dart';

class FortuneController extends GetxController {
  var currentReading = ''.obs;
  var interpretation = ''.obs;
  var symbolsDetected = <String>[].obs;
  var category = ''.obs;
  var accuracyLevel = ''.obs;
  var isLoading = false.obs;
  var hasError = false.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadReadingData();
  }

  void _loadReadingData() {
    try {
      // Fetch the model placed by CoffeeRitualController
      final model = Get.find<CoffeeReadingModel>();

      if (model.reading != null) {
        final reading = model.reading!;
        currentReading.value = _formatTitle(reading.category);
        interpretation.value = reading.interpretation;
        symbolsDetected.value = reading.symbolsDetected;
        category.value = reading.category;
        accuracyLevel.value = reading.accuracyLevel;
      } else {
        hasError.value = true;
        errorMessage.value = model.message;
      }
    } catch (e) {
      hasError.value = true;
      errorMessage.value = StringConstants.couldNotLoadReading.tr;
    }
  }

  String _formatTitle(String cat) {
    switch (cat.toLowerCase()) {
      case 'love':
        return StringConstants.loveReading.tr;
      case 'career':
        return StringConstants.careerReading.tr;
      case 'money':
        return StringConstants.moneyReading.tr;
      case 'health':
        return StringConstants.healthReading.tr;
      case 'family':
        return StringConstants.familyReading.tr;
      default:
        return StringConstants.generalReading.tr;
    }
  }

  String getLocalizedCategory() {
    switch (category.value.toLowerCase()) {
      case 'love':
        return StringConstants.love.tr;
      case 'career':
        return StringConstants.career.tr;
      case 'money':
        return StringConstants.money.tr;
      case 'health':
        return StringConstants.health.tr;
      case 'family':
        return StringConstants.family.tr;
      default:
        return StringConstants.general.tr;
    }
  }

  IconData getCategoryIcon() {
    switch (category.value.toLowerCase()) {
      case 'love':
        return Icons.favorite;
      case 'career':
        return Icons.work;
      case 'money':
        return Icons.account_balance_wallet;
      case 'health':
        return Icons.health_and_safety;
      case 'general':
        return Icons.family_restroom;
      default:
        return Icons.auto_awesome;
    }
  }

  void getAnotherReading() {
    Get.offNamedUntil(
      Routes.READING_FOCUS,
          (route) => route.settings.name == Routes.NAV_BAR,
    );
  }

  void saveReading() {
    Get.snackbar(
      StringConstants.saved.tr,
      StringConstants.yourReadingHasBeenSaved.tr,
      backgroundColor: AppColors.primaryColor,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  void learnMore() {
    Get.snackbar(
      StringConstants.learnMore.tr,
      StringConstants.openingDetailedInfo.tr,
      backgroundColor: AppColors.primaryColor,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }
}
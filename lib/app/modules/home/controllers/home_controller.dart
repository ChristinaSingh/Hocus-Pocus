import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/blocked_account_checker.dart';
import '../../../data/apis/api_constants/api_url_constants.dart';
import '../../../data/apis/api_methods/auth_service.dart';
import '../../../data/apis/api_models/home_data_model.dart';
import '../../../data/constants/string_constants.dart';
import '../../../routes/app_pages.dart';

class HomeController extends GetxController {
  final AuthService _authService = AuthService();
  final count = 0.obs;
  final userName = ''.obs;
  final userTokens = 0.obs;
  final userProfileImage = ''.obs;
  final userEmail = ''.obs;

  final isProfileFetching = true.obs;
  final isLoading = true.obs;
  final errorMessage = ''.obs;

  final categories = <Categories>[].obs;
  final currentTab = 0.obs;

  // Index matches display order: Coffee(0), Tarot(1), Katina(2), Dream(3)
  final List<String> cardImages = [
    'assets/images/ic_home_card_2.png', // Coffee — ID 2
    'assets/images/ic_home_card_1.png', // Tarot — ID 1
    'assets/images/ic_home_card_3.png', // Katina — ID 3
    'assets/images/ic_home_card_4.png', // Dream — ID 4
  ];

  // Map category ID to card image
  final Map<int, String> categoryImages = {
    1: 'assets/images/ic_home_card_1.png', // Tarot
    2: 'assets/images/ic_home_card_2.png', // Coffee
    3: 'assets/images/ic_home_card_3.png', // Katina
    4: 'assets/images/ic_home_card_4.png', // Dream
  };

  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    try {
      isProfileFetching.value = true;
      final profile = await _authService.getProfile();

      if (profile.profile != null) {
        final d = profile.profile!;
        if (d.profilePicture != null && d.profilePicture!.isNotEmpty) {
          if (!d.profilePicture!.startsWith('http')) {
            userProfileImage.value =
            '${ApiUrlConstants.imageBaseUrl}${d.profilePicture}';
          } else {
            userProfileImage.value = d.profilePicture!;
          }
        } else {
          userProfileImage.value = '';
        }
      }
    } catch (e) {
      // ✅ Check if blocked — if yes, dialog is shown, skip snackbar
      if (BlockedAccountChecker.handleIfBlocked(e)) return;
      // otherwise silently fail (your original behavior)
    } finally {
      isProfileFetching.value = false;
    }
  }


  Future<void> fetchHomeData() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _authService.getHomeData();

      if (result.status == 1) {
        // User info
        if (result.user != null) {
          userName.value = result.user!.fullName ?? StringConstants.user.tr;
          userEmail.value = result.user!.email ?? '';
        }

        // Tokens
        if (result.tokenBalance != null) {
          userTokens.value = result.tokenBalance ?? 0;
        }

        // Categories — reordered to match client requirement:
        // Coffee(2), Tarot(1), Katina(3), Dream(4)
        if (result.categories != null) {
          final raw = result.categories ?? [];
          final ordered = <Categories>[];

          // Pull items by ID in the desired display order
          final desiredOrder = [2, 1, 3, 4];
          for (final id in desiredOrder) {
            final match = raw.where((c) => c.id == id);
            if (match.isNotEmpty) ordered.add(match.first);
          }

          // Append any remaining items not in desiredOrder (future-proofing)
          for (final c in raw) {
            if (!desiredOrder.contains(c.id)) ordered.add(c);
          }

          categories.value = ordered;
        }
      }
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar(
        StringConstants.error.tr,
        StringConstants.failedToLoadHomeData.tr,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Get translated category name
  String getTranslatedName(Categories category) {
    return TranslationHelper.getTranslatedCategoryName(
      category.id,
      category.name,
    );
  }

  /// Get translated category subtitle
  String getTranslatedSubtitle(Categories category) {
    return TranslationHelper.getTranslatedCategorySubtitle(
      category.id,
      category.subtitle,
    );
  }

  /// Get translated category description
  String getTranslatedDescription(Categories category) {
    return TranslationHelper.getTranslatedCategoryDescription(
      category.id,
      category.description,
    );
  }

  /// Get translated label
  String getTranslatedLabel(Categories category) {
    return TranslationHelper.getTranslatedLabel(
      category.isFreeAvailable,
      category.tokenCost,
    );
  }

  void openCategory(Categories category) {
    if (category.isFreeAvailable == true) {
      _navigateWithCategory(category);
      return;
    }

    final cost = category.tokenCost ?? 0;
    if (!(category.userCanAfford ?? false)) {
      final translatedName = getTranslatedName(category);
      final message = StringConstants.youNeedTokensToAccess.tr
          .replaceAll('{cost}', '$cost')
          .replaceAll('{name}', translatedName);

      Get.snackbar(
        StringConstants.insufficientTokens.tr,
        message,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    _navigateWithCategory(category);
  }

  void _navigateWithCategory(Categories category) {
    switch (category.id) {
      case 1:
        Get.toNamed(
          Routes.TAROT_FORTUNE,
          arguments: {'categoryId': category.id, 'category': category},
        )?.then((_) async => await fetchHomeData());
        break;
      case 2:
        Get.toNamed(
          Routes.READING_FOCUS,
          arguments: {'categoryId': category.id, 'category': category},
        )?.then((_) async => await fetchHomeData());
        break;
      case 3:
        Get.toNamed(
          Routes.KATING_FORTUNE,
          arguments: {'categoryId': category.id, 'category': category},
        )?.then((_) async => await fetchHomeData());
        break;
      case 4:
        Get.toNamed(
          Routes.DREAMS,
          arguments: {'categoryId': category.id, 'category': category},
        )?.then((_) async => await fetchHomeData());
        break;
      default:
        Get.toNamed(
          Routes.READING_FOCUS,
          arguments: {'categoryId': category.id, 'category': category},
        )?.then((_) async => await fetchHomeData());
    }
  }

  void openNotifications() {
    Get.toNamed(Routes.NOTIFICATIONS);
  }

  void changeTab(int index) {
    currentTab.value = index;
  }

  String getCardImage(int index) {
    if (index < categories.length) {
      final categoryId = categories[index].id;
      if (categoryId != null && categoryImages.containsKey(categoryId)) {
        return categoryImages[categoryId]!;
      }
    }
    if (index < cardImages.length) return cardImages[index];
    return cardImages[0];
  }

  /// Get card image by category ID
  String getCardImageById(int? categoryId) {
    if (categoryId != null && categoryImages.containsKey(categoryId)) {
      return categoryImages[categoryId]!;
    }
    return cardImages[0];
  }

  void navigateToUpdateProfile() {
    Get.toNamed(Routes.UPDATE_PROFILE)?.then((_) {
      fetchProfile();
    });
  }

  void increment() => count.value++;
}



class TranslationHelper {
  /// Maps category ID to translation key for name
  static String getCategoryNameKey(int? categoryId) {
    switch (categoryId) {
      case 1:
        return StringConstants.tarotReading;
      case 2:
        return StringConstants.coffeeReading;
      case 3:
        return StringConstants.katinaFortune;
      case 4:
        return StringConstants.dreamInterpretation;
      default:
        return '';
    }
  }

  /// Maps category ID to translation key for subtitle
  static String getCategorySubtitleKey(int? categoryId) {
    switch (categoryId) {
      case 1:
        return StringConstants.tarotSubtitle;
      case 2:
        return StringConstants.coffeeSubtitle;
      case 3:
        return StringConstants.katinaSubtitle;
      case 4:
        return StringConstants.dreamSubtitle;
      default:
        return '';
    }
  }

  /// Maps category ID to translation key for description
  static String getCategoryDescriptionKey(int? categoryId) {
    switch (categoryId) {
      case 1:
        return StringConstants.tarotDescription;
      case 2:
        return StringConstants.coffeeDescription;
      case 3:
        return StringConstants.katinaDescription;
      case 4:
        return StringConstants.dreamDescription;
      default:
        return '';
    }
  }

  /// Get translated category name
  static String getTranslatedCategoryName(int? categoryId, String? fallback) {
    final key = getCategoryNameKey(categoryId);
    if (key.isEmpty) return fallback ?? '';
    return key.tr;
  }

  /// Get translated category subtitle
  static String getTranslatedCategorySubtitle(int? categoryId, String? fallback) {
    final key = getCategorySubtitleKey(categoryId);
    if (key.isEmpty) return fallback ?? '';
    return key.tr;
  }

  /// Get translated category description
  static String getTranslatedCategoryDescription(int? categoryId, String? fallback) {
    final key = getCategoryDescriptionKey(categoryId);
    if (key.isEmpty) return fallback ?? '';
    return key.tr;
  }

  /// Get translated label based on free availability and token cost
  static String getTranslatedLabel(bool? isFreeAvailable, int? tokenCost) {
    if (isFreeAvailable == true) {
      return StringConstants.freeDailyReading.tr;
    }
    return StringConstants.tokensRequired.tr.replaceAll('{count}', '${tokenCost ?? 0}');
  }

  /// Maps English category name to translation key (fallback method)
  static String getCategoryNameKeyFromEnglish(String? englishName) {
    if (englishName == null) return '';

    final normalizedName = englishName.toLowerCase().trim();

    if (normalizedName.contains('tarot')) {
      return StringConstants.tarotReading;
    } else if (normalizedName.contains('coffee')) {
      return StringConstants.coffeeReading;
    } else if (normalizedName.contains('katina') || normalizedName.contains('crystal')) {
      return StringConstants.katinaFortune;
    } else if (normalizedName.contains('dream')) {
      return StringConstants.dreamInterpretation;
    }

    return '';
  }

  /// Get translated name from English name (fallback method)
  static String getTranslatedNameFromEnglish(String? englishName) {
    final key = getCategoryNameKeyFromEnglish(englishName);
    if (key.isEmpty) return englishName ?? '';
    return key.tr;
  }
}
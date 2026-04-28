import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../../data/apis/api_methods/storage_service.dart';
import '../../../data/constants/string_constants.dart';
import '../../../routes/app_pages.dart';

class DreamsController extends GetxController {
  final dreamTextController = TextEditingController();
  final scrollController = ScrollController();

  var isLoading = false.obs;
  var interpretationResult = ''.obs;
  var hasResult = false.obs;
  var errorMessage = ''.obs;
  var wordCount = 0.obs;
  var remainingTokens = 0.obs;
  var readingType = ''.obs;

  var loadingPhase = 0.obs;

  static const String apiUrl =
      'https://api.hocuspocusapp.com/api/dream-interpretation';

  @override
  void onInit() {
    super.onInit();
    dreamTextController.addListener(_updateWordCount);
  }

  void _updateWordCount() {
    final text = dreamTextController.text.trim();
    wordCount.value = text.isEmpty ? 0 : text.split(RegExp(r'\s+')).length;
  }

  Future<void> interpretDream() async {
    final dreamText = dreamTextController.text.trim();

    debugPrint("🔹 Dream Text: $dreamText");

    if (dreamText.isEmpty) {
      debugPrint("❌ Dream text is empty");
      _snack(
        StringConstants.dreamRequired.tr,
        StringConstants.describeDreamFirst.tr,
        Icons.nights_stay,
      );
      return;
    }

    if (dreamText.split(RegExp(r'\s+')).length < 5) {
      debugPrint("❌ Dream text too short");
      _snack(
        StringConstants.moreDetailNeeded.tr,
        StringConstants.describeInMoreDetail.tr,
        Icons.edit_note_rounded,
      );
      return;
    }

    isLoading.value = true;
    loadingPhase.value = 1;
    errorMessage.value = '';
    hasResult.value = false;

    debugPrint("🚀 Starting API call...");

    try {
      final String? authToken = StorageService().getToken();

      debugPrint("🔐 Token: $authToken");

      if (authToken == null || authToken.isEmpty) {
        debugPrint("❌ No auth token found");
        errorMessage.value = StringConstants.userNotAuthenticated.tr;
        return;
      }

      await Future.delayed(const Duration(milliseconds: 800));
      loadingPhase.value = 2;
      debugPrint("⏳ Phase 2 started");

      final response = await http
          .post(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer $authToken',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'dream_description': dreamText,
        },
      )
          .timeout(const Duration(seconds: 90));

      debugPrint("📡 API Response Status: ${response.statusCode}");
      debugPrint("📦 API Response Body: ${response.body}");

      loadingPhase.value = 3;
      await Future.delayed(const Duration(milliseconds: 600));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        debugPrint("✅ Parsed Response: $data");

        if (data['status'] == 1) {
          final reading = data['reading'];

          debugPrint("🎯 Interpretation: ${reading['interpretation']}");
          debugPrint("📊 Type: ${reading['type']}");
          debugPrint("🪙 Remaining Tokens: ${data['remaining_tokens']}");

          interpretationResult.value = reading['interpretation'] ?? '';
          readingType.value =
              reading['type'] ?? StringConstants.dreamInterpretation.tr;
          remainingTokens.value = data['remaining_tokens'] ?? 0;
          hasResult.value = true;

          await Future.delayed(const Duration(milliseconds: 300));

          if (scrollController.hasClients) {
            debugPrint("📜 Scrolling to bottom");
            scrollController.animateTo(
              scrollController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeInOut,
            );
          }
        } else {
          debugPrint("⚠️ API returned status != 1");
          errorMessage.value =
              data['message'] ?? StringConstants.unableToInterpretDream.tr;
        }
      } else if (response.statusCode == 401) {
        debugPrint("❌ Unauthorized (401)");
        errorMessage.value = StringConstants.sessionExpired.tr;
      } else if (response.statusCode == 403) {
        debugPrint("❌ Forbidden (403) - Profile incomplete");
        errorMessage.value = StringConstants.completeProfileBeforeDream.tr;
      } else {
        debugPrint("❌ Server error: ${response.statusCode}");
        final data = json.decode(response.body);
        errorMessage.value =
            data['message'] ??
                '${StringConstants.serverError.tr} (${response.statusCode}).';
      }
    } catch (e) {
      final message = e.toString();

      debugPrint("🔥 Exception caught: $message");

      if (message.contains('403')) {
        debugPrint("⚠️ 403 detected in exception");
        errorMessage.value = StringConstants.completeProfileDreamMessage.tr;
        isLoading.value = false;
        _showCompleteProfileDialog();
        return;
      }

      if (message.contains('TimeoutException')) {
        debugPrint("⏱️ Request timed out");
        errorMessage.value = StringConstants.requestTimedOut.tr;
      } else {
        debugPrint("🌐 Connection error");
        errorMessage.value = StringConstants.connectionError.tr;
      }
    } finally {
      debugPrint("🏁 API call finished");
      isLoading.value = false;
      loadingPhase.value = 0;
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
                StringConstants.completeProfileDreamMessage.tr,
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

  void resetInterpretation() {
    hasResult.value = false;
    interpretationResult.value = '';
    errorMessage.value = '';
  }

  void clearAll() {
    dreamTextController.clear();
    hasResult.value = false;
    interpretationResult.value = '';
    errorMessage.value = '';
    wordCount.value = 0;
    remainingTokens.value = 0;
  }

  void _snack(String title, String message, IconData icon) {
    Get.snackbar(
      title,
      message,
      backgroundColor: const Color(0xFF6B3FA0),
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      icon: Icon(icon, color: Colors.white),
    );
  }

  @override
  void onClose() {
    dreamTextController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}
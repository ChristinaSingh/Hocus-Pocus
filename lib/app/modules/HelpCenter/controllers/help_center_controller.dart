import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/apis/api_methods/support_service.dart';
import '../../../data/apis/api_models/support_messages_model.dart';
import '../../../data/constants/string_constants.dart';

class HelpCenterController extends GetxController {
  final SupportService _supportService = SupportService();

  // ── Form fields ──
  final subjectController = TextEditingController();
  final messageController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  // ── State ──
  final isSubmitting = false.obs;
  final isLoadingMessages = false.obs;
  final supportMessages = <SupportMessage>[].obs;
  final totalMessages = 0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchMessages();
  }

  @override
  void onClose() {
    subjectController.dispose();
    messageController.dispose();
    super.onClose();
  }

  // ────────────────────────────────────────────
  //  Submit support / contact request
  // ────────────────────────────────────────────

  Future<void> submitContactRequest() async {
    if (!formKey.currentState!.validate()) return;

    try {
      isSubmitting.value = true;

      final response = await _supportService.submitContact(
        subject: subjectController.text.trim(),
        message: messageController.text.trim(),
      );

      if (response.status == 1) {
        subjectController.clear();
        messageController.clear();

        Get.back(); // close bottom sheet
        Get.snackbar(
          StringConstants.success.tr,
          response.message ?? StringConstants.supportRequestSuccess.tr,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          margin: const EdgeInsets.all(16),
          duration: const Duration(seconds: 3),
        );

        // refresh the list
        fetchMessages();
      } else {
        Get.snackbar(
          StringConstants.error.tr,
          response.message ?? StringConstants.somethingWentWrong.tr,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          margin: const EdgeInsets.all(16),
        );
      }
    } catch (e) {
      Get.snackbar(
        StringConstants.error.tr,
        e.toString().replaceAll('Exception: ', ''),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  // ────────────────────────────────────────────
  //  Fetch support messages
  // ────────────────────────────────────────────
  Future<void> fetchMessages() async {
    try {
      isLoadingMessages.value = true;

      final response = await _supportService.getMessages();

      if (response.status == 1) {
        supportMessages.value = response.messages ?? [];
        totalMessages.value = response.total ?? 0;
      }
    } catch (e) {
      debugPrint('Error fetching messages: $e');
    } finally {
      isLoadingMessages.value = false;
    }
  }

  // ────────────────────────────────────────────
  //  Open "Contact Us" bottom sheet
  // ────────────────────────────────────────────
  void openContactSheet() {
    subjectController.clear();
    messageController.clear();
    Get.bottomSheet(
      _buildContactBottomSheet(),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  Widget _buildContactBottomSheet() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                width: 50,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 20),

              Text(
                StringConstants.contactSupport.tr,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                StringConstants.contactSupportDescription.tr,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 24),

              // Subject
              TextFormField(
                controller: subjectController,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: StringConstants.subject.tr,
                  hintText: StringConstants.enterSubject.tr,
                  prefixIcon: const Icon(Icons.subject),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return StringConstants.pleaseEnterSubject.tr;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Message
              TextFormField(
                controller: messageController,
                maxLines: 5,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  labelText: StringConstants.message.tr,
                  hintText: StringConstants.describeYourIssue.tr,
                  alignLabelWithHint: true,
                  prefixIcon: const Padding(
                    padding: EdgeInsets.only(bottom: 80),
                    child: Icon(Icons.message_outlined),
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return StringConstants.pleaseEnterMessage.tr;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Submit button
              Obx(
                    () => SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: isSubmitting.value ? null : submitContactRequest,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE5A04B),
                      disabledBackgroundColor: Colors.grey.shade400,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: isSubmitting.value
                        ? const SizedBox(
                      height: 24,
                      width: 24,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.5,
                      ),
                    )
                        : Text(
                      StringConstants.submit.tr,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  // ────────────────────────────────────────────
  //  Existing helpers
  // ────────────────────────────────────────────
  void onPhonePressed() {
    debugPrint("Calling +1 (917) 555-6789");
  }

  void onEmailPressed() {
    debugPrint("Emailing company@gmail.com");
  }

  void onBackPressed() {
    Get.back();
  }
}
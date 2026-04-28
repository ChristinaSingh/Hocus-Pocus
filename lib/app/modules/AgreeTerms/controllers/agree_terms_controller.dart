import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hocus_pocus/app/data/constants/string_constants.dart';
import 'package:hocus_pocus/app/routes/app_pages.dart';

class AgreeTermsController extends GetxController {
  final RxBool isAgreed = false.obs;

  void toggleAgreement() {
    isAgreed.value = !isAgreed.value;
  }

  void onGetStarted() {
    if (isAgreed.value) {
      Get.toNamed(Routes.LOGIN);
    } else {
      Get.snackbar(
        StringConstants.agreeTermsSnackRequired.tr,
        StringConstants.agreeTermsSnackRequiredMsg.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
      );
    }
  }

  void openFullTerms() {
    Get.snackbar(
      StringConstants.agreeTermsSnackTerms.tr,
      StringConstants.agreeTermsSnackTermsMsg.tr,
      snackPosition: SnackPosition.BOTTOM,
    );
    // Get.to(() => FullTermsScreen());
  }
}
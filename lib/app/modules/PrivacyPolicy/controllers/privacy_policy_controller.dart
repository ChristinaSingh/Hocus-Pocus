import 'package:get/get.dart';

class PrivacyPolicyController extends GetxController {
  RxBool isLoading = true.obs;

  final count = 0.obs;

  @override
  void onInit() {
    super.onInit();
    startLoadingDelay();
  }

  Future<void> startLoadingDelay() async {
    isLoading.value = true; // Set false first (start waiting)
    await Future.delayed(const Duration(seconds: 1));
    isLoading.value = false; // Set true after 10 seconds
    increment();
  }

  void increment() => count.value++;
}

import 'package:get/get.dart';

import '../controllers/first_choose_language_controller.dart';

class FirstChooseLanguageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FirstChooseLanguageController>(
      () => FirstChooseLanguageController(),
    );
  }
}

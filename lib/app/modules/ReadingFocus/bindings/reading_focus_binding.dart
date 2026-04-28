import 'package:get/get.dart';

import '../controllers/reading_focus_controller.dart';

class ReadingFocusBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReadingFocusController>(
      () => ReadingFocusController(),
    );
  }
}

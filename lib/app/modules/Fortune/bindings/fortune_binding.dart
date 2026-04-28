import 'package:get/get.dart';

import '../controllers/fortune_controller.dart';

class FortuneBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FortuneController>(
      () => FortuneController(),
    );
  }
}

import 'package:get/get.dart';

import '../controllers/tarot_fortune_controller.dart';

class TarotFortuneBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TarotFortuneController>(
      () => TarotFortuneController(),
    );
  }
}

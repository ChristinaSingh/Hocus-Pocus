import 'package:get/get.dart';

import '../controllers/kating_fortune_controller.dart';

class KatingFortuneBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KatingFortuneController>(
      () => KatingFortuneController(),
    );
  }
}

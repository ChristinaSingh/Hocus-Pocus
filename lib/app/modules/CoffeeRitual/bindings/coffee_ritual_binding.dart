import 'package:get/get.dart';

import '../controllers/coffee_ritual_controller.dart';

class CoffeeRitualBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CoffeeRitualController>(
      () => CoffeeRitualController(),
    );
  }
}

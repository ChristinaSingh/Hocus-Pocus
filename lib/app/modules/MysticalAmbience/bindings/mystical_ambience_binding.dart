import 'package:get/get.dart';

import '../controllers/mystical_ambience_controller.dart';

class MysticalAmbienceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MysticalAmbienceController>(
      () => MysticalAmbienceController(),
    );
  }
}

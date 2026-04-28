import 'package:get/get.dart';

import '../controllers/tokens_screen_controller.dart';

class TokensScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TokensScreenController>(
      () => TokensScreenController(),
    );
  }
}

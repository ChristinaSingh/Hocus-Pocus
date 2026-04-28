import 'package:get/get.dart';

import '../controllers/agree_terms_controller.dart';

class AgreeTermsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AgreeTermsController>(
      () => AgreeTermsController(),
    );
  }
}

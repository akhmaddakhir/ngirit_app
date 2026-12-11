import 'package:get/get.dart';

import '../controllers/quota_controller.dart';

class QuotaBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QuotaController>(QuotaController.new);
  }
}

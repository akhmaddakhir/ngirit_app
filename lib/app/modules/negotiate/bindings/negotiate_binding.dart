import 'package:get/get.dart';

import '../controllers/negotiate_controller.dart';

class NegotiateBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NegotiateController>(NegotiateController.new);
  }
}

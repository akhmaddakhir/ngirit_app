import 'package:get/get.dart';

import '../../home/controllers/home_controller.dart';
import '../../negotiate/controllers/negotiate_controller.dart';
import '../../profile/controllers/profile_controller.dart';
import '../../quota/controllers/quota_controller.dart';
import '../controllers/navigation_controller.dart';

class NavigationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NavigationController>(NavigationController.new);
    Get.lazyPut<HomeController>(HomeController.new);
    Get.lazyPut<QuotaController>(QuotaController.new);
    Get.lazyPut<NegotiateController>(NegotiateController.new);
    Get.lazyPut<ProfileController>(ProfileController.new);
  }
}

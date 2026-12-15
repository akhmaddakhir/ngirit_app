import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class PermissionController extends GetxController {
  final accessibilityGranted = false.obs;
  final usageAccessGranted = false.obs;
  final notificationGranted = false.obs;

  int get grantedCount =>
      (accessibilityGranted.value ? 1 : 0) +
      (usageAccessGranted.value ? 1 : 0) +
      (notificationGranted.value ? 1 : 0);

  bool get allGranted => grantedCount == 3;

  void toggleAccessibility() {
    accessibilityGranted.value = !accessibilityGranted.value;
  }

  void toggleUsageAccess() {
    usageAccessGranted.value = !usageAccessGranted.value;
  }

  void toggleNotification() {
    notificationGranted.value = !notificationGranted.value;
  }

  void continueToApp() {
    if (allGranted) {
      Get.offAllNamed(Routes.navigation);
    }
  }
}

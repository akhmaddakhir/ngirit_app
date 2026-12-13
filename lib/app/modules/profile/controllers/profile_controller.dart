import 'package:get/get.dart';

class ProfileController extends GetxController {
  final userName = 'Pengguna'.obs;
  final email = 'email@example.com'.obs;
  final warningThreshold = 20.obs;
  final autoRenewPeriod = true.obs;
  final hideBalance = false.obs;
  final notificationsEnabled = true.obs;
  final cacheSizeLabel = '12 MB'.obs;

  void updateName(String value) {
    final trimmed = value.trim();
    if (trimmed.isNotEmpty) {
      userName.value = trimmed;
    }
  }

  void clearCache() {
    cacheSizeLabel.value = '0 MB';
  }
}

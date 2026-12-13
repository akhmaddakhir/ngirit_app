import 'package:get/get.dart';

class ProfileController extends GetxController {
  final userName = 'Pengguna'.obs;
  final email = 'email@example.com'.obs;

  void updateName(String value) {
    final trimmed = value.trim();
    if (trimmed.isNotEmpty) {
      userName.value = trimmed;
    }
  }
}

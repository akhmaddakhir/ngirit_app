import 'package:get/get.dart';

class HomeController extends GetxController {
  final userName = 'Pengguna'.obs;
  final remainingAmount = 'Rp 0'.obs;
  final usedAmount = 'Rp 0'.obs;
  final periodUntil = 'Belum diatur'.obs;
  final usageProgress = 0.0.obs;

  String get greeting {
    final hour = DateTime.now().hour;
    if (hour >= 4 && hour < 12) {
      return 'Good Morning!';
    }
    if (hour >= 12 && hour < 15) {
      return 'Good Afternoon!';
    }
    if (hour >= 15 && hour < 18) {
      return 'Good Evening!';
    }
    return 'Good Night!';
  }
}

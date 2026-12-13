import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final userName = 'Pengguna'.obs;
  final email = 'email@example.com'.obs;
  final warningThreshold = 20.obs;
  final warningThresholdController = TextEditingController(text: '20');
  final autoRenewPeriod = true.obs;
  final hideBalance = false.obs;
  final notificationsEnabled = true.obs;
  final darkMode = false.obs;
  final selectedLanguage = 'Indonesia'.obs;
  final cacheSizeLabel = '12 MB'.obs;

  void updateName(String value) {
    final trimmed = value.trim();
    if (trimmed.isNotEmpty) {
      userName.value = trimmed;
    }
  }

  void onWarningThresholdChanged(String raw) {
    final parsed = int.tryParse(raw);
    if (parsed != null) {
      warningThreshold.value = parsed.clamp(1, 99);
    }
  }

  void clearCache() {
    cacheSizeLabel.value = '0 MB';
  }

  @override
  void onClose() {
    warningThresholdController.dispose();
    super.onClose();
  }
}

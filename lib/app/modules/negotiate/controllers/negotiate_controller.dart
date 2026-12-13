import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../models/negotiate_history.dart';

class NegotiateController extends GetxController {
  static const int unlockDurationSeconds = 15 * 60;

  final reasonController = TextEditingController();
  final _imagePicker = ImagePicker();
  final capturedPhotoPath = RxnString();
  final isUnlockActive = false.obs;
  final remainingSeconds = unlockDurationSeconds.obs;
  final activeReason = ''.obs;
  Timer? _countdownTimer;

  final requestHistory = <NegotiateHistory>[
    const NegotiateHistory(
      reason: 'Tambal ban di jalan',
      dateLabel: '10 Des · 19:20',
      statusLabel: 'Disetujui',
      detailLabel: '15 mnt',
      isApproved: true,
      aiNote:
          'Kondisi darurat kendaraan terverifikasi. Akses pembayaran dibuka sementara selama 15 menit.',
    ),
    const NegotiateHistory(
      reason: 'Beli obat demam',
      dateLabel: '28 Nov · 21:05',
      statusLabel: 'Disetujui',
      detailLabel: '15 mnt',
      isApproved: true,
      aiNote:
          'Kebutuhan kesehatan mendesak terverifikasi. Akses pembayaran dibuka sementara selama 15 menit.',
    ),
    const NegotiateHistory(
      reason: 'Beli kopi nongkrong',
      dateLabel: '25 Nov · 16:40',
      statusLabel: 'Ditolak',
      isApproved: false,
      aiNote:
          'Tidak termasuk kebutuhan darurat. Pembayaran tetap dikunci agar jatah periode ini tetap aman.',
    ),
  ].obs;

  Future<void> captureLivePhoto() async {
    final photo = await _imagePicker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
      maxWidth: 1280,
    );
    if (photo != null) {
      capturedPhotoPath.value = photo.path;
    }
  }

  void clearCapturedPhoto() {
    capturedPhotoPath.value = null;
  }

  String get formattedCountdown {
    final total = remainingSeconds.value;
    final minutes = (total ~/ 60).toString().padLeft(2, '0');
    final seconds = (total % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  double get countdownProgress =>
      remainingSeconds.value / unlockDurationSeconds;

  void submitRequest() {
    final trimmed = reasonController.text.trim();
    activeReason.value = trimmed.isEmpty ? 'Kebutuhan darurat' : trimmed;
    remainingSeconds.value = unlockDurationSeconds;
    isUnlockActive.value = true;
    reasonController.clear();
    capturedPhotoPath.value = null;

    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (remainingSeconds.value <= 1) {
        endUnlockSession();
      } else {
        remainingSeconds.value--;
      }
    });
  }

  void endUnlockSession() {
    _countdownTimer?.cancel();
    _countdownTimer = null;
    isUnlockActive.value = false;
  }

  @override
  void onClose() {
    _countdownTimer?.cancel();
    reasonController.dispose();
    super.onClose();
  }
}

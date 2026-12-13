import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../models/negotiate_history.dart';

class NegotiateController extends GetxController {
  final reasonController = TextEditingController();
  final _imagePicker = ImagePicker();
  final capturedPhotoPath = RxnString();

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

  @override
  void onClose() {
    reasonController.dispose();
    super.onClose();
  }
}

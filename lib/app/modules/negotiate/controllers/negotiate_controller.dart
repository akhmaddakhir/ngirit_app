import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../models/negotiate_history.dart';

class NegotiateController extends GetxController {
  final reasonController = TextEditingController();

  final requestHistory = <NegotiateHistory>[
    const NegotiateHistory(
      reason: 'Tambal ban di jalan',
      dateLabel: '10 Des · 19:20',
      statusLabel: 'Disetujui',
      detailLabel: '15 menit',
      isApproved: true,
    ),
    const NegotiateHistory(
      reason: 'Beli obat demam',
      dateLabel: '28 Nov · 21:05',
      statusLabel: 'Disetujui',
      detailLabel: '15 menit',
      isApproved: true,
    ),
    const NegotiateHistory(
      reason: 'Beli kopi nongkrong',
      dateLabel: '25 Nov · 16:40',
      statusLabel: 'Ditolak',
      detailLabel: 'Bukan darurat',
      isApproved: false,
    ),
  ].obs;

  @override
  void onClose() {
    reasonController.dispose();
    super.onClose();
  }
}

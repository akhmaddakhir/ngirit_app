import 'package:flutter/painting.dart';

class NegotiateHistory {
  const NegotiateHistory({
    required this.reason,
    required this.dateLabel,
    required this.statusLabel,
    this.detailLabel,
    required this.isApproved,
    this.aiNote,
    this.photo,
  });

  final String reason;
  final String dateLabel;
  final String statusLabel;
  final String? detailLabel;
  final bool isApproved;
  final String? aiNote;
  final ImageProvider? photo;
}

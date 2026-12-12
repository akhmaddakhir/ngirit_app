import 'package:flutter/painting.dart';

class NegotiateHistory {
  const NegotiateHistory({
    required this.reason,
    required this.dateLabel,
    required this.statusLabel,
    required this.detailLabel,
    required this.isApproved,
    this.photo,
  });

  final String reason;
  final String dateLabel;
  final String statusLabel;
  final String detailLabel;
  final bool isApproved;
  final ImageProvider? photo;
}

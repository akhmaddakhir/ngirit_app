class QuotaHistory {
  const QuotaHistory({
    required this.periodLabel,
    required this.usageSummary,
    required this.deltaLabel,
    required this.statusLabel,
    required this.isWithinLimit,
  });

  final String periodLabel;
  final String usageSummary;
  final String deltaLabel;
  final String statusLabel;
  final bool isWithinLimit;
}

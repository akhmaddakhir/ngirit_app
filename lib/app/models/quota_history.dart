import 'negotiate_history.dart';
import 'spending_category.dart';

class QuotaHistory {
  const QuotaHistory({
    required this.periodLabel,
    required this.usageSummary,
    required this.deltaLabel,
    required this.statusLabel,
    required this.isWithinLimit,
    required this.spentLabel,
    required this.limitLabel,
    required this.deltaAmountLabel,
    required this.dailyAverageLabel,
    required this.progress,
    this.categories = const [],
    this.negotiations = const [],
  });

  final String periodLabel;
  final String usageSummary;
  final String deltaLabel;
  final String statusLabel;
  final bool isWithinLimit;
  final String spentLabel;
  final String limitLabel;
  final String deltaAmountLabel;
  final String dailyAverageLabel;
  final double progress;
  final List<SpendingCategory> categories;
  final List<NegotiateHistory> negotiations;
}

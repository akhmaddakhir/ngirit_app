import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../models/negotiate_history.dart';
import '../../../models/quota_history.dart';
import '../../../models/spending_category.dart';
import '../../../theme/theme.dart';

enum QuotaPeriodType { daily, weekly, monthly, custom }

class QuotaController extends GetxController {
  final amountController = TextEditingController(text: '500.000');
  final selectedPeriod = QuotaPeriodType.weekly.obs;
  final currentAmount = 500000.obs;
  final customEndDate = Rxn<DateTime>();
  final isQuotaActive = false.obs;

  final periodHistory = <QuotaHistory>[
    const QuotaHistory(
      periodLabel: '1 - 7 Des',
      usageSummary: 'Rp 420rb / 500rb',
      deltaLabel: 'Sisa 80rb',
      statusLabel: 'Hemat',
      isWithinLimit: true,
      spentLabel: 'Rp 420.000',
      limitLabel: 'Rp 500.000',
      deltaAmountLabel: 'Rp 80.000',
      dailyAverageLabel: 'Rp 60.000',
      progress: 0.84,
      categories: [
        SpendingCategory(
          name: 'Makanan',
          amountLabel: 'Rp 189rb',
          icon: IconsaxPlusBold.reserve,
          percentage: 45,
          color: AppColors.categoryFood,
          softColor: AppColors.categoryFoodSoft,
        ),
        SpendingCategory(
          name: 'Transport',
          amountLabel: 'Rp 105rb',
          icon: IconsaxPlusBold.car,
          percentage: 25,
          color: AppColors.categoryTransport,
          softColor: AppColors.categoryTransportSoft,
        ),
        SpendingCategory(
          name: 'Belanja',
          amountLabel: 'Rp 76rb',
          icon: IconsaxPlusBold.bag_2,
          percentage: 18,
          color: AppColors.categoryShopping,
          softColor: AppColors.categoryShoppingSoft,
        ),
        SpendingCategory(
          name: 'Tagihan',
          amountLabel: 'Rp 50rb',
          icon: IconsaxPlusBold.receipt_2,
          percentage: 12,
          color: AppColors.categoryBills,
          softColor: AppColors.categoryBillsSoft,
        ),
      ],
    ),
    const QuotaHistory(
      periodLabel: '24 - 30 Nov',
      usageSummary: 'Rp 550rb / 500rb',
      deltaLabel: 'Lewat 50rb',
      statusLabel: 'Nego 1x',
      isWithinLimit: false,
      spentLabel: 'Rp 550.000',
      limitLabel: 'Rp 500.000',
      deltaAmountLabel: 'Rp 50.000',
      dailyAverageLabel: 'Rp 78.571',
      progress: 1.0,
      categories: [
        SpendingCategory(
          name: 'Makanan',
          amountLabel: 'Rp 209rb',
          icon: IconsaxPlusBold.reserve,
          percentage: 38,
          color: AppColors.categoryFood,
          softColor: AppColors.categoryFoodSoft,
        ),
        SpendingCategory(
          name: 'Transport',
          amountLabel: 'Rp 154rb',
          icon: IconsaxPlusBold.car,
          percentage: 28,
          color: AppColors.categoryTransport,
          softColor: AppColors.categoryTransportSoft,
        ),
        SpendingCategory(
          name: 'Belanja',
          amountLabel: 'Rp 121rb',
          icon: IconsaxPlusBold.bag_2,
          percentage: 22,
          color: AppColors.categoryShopping,
          softColor: AppColors.categoryShoppingSoft,
        ),
        SpendingCategory(
          name: 'Tagihan',
          amountLabel: 'Rp 66rb',
          icon: IconsaxPlusBold.receipt_2,
          percentage: 12,
          color: AppColors.categoryBills,
          softColor: AppColors.categoryBillsSoft,
        ),
      ],
      negotiations: [
        NegotiateHistory(
          reason: 'Beli obat demam',
          dateLabel: '28 Nov · 21:05',
          statusLabel: 'Disetujui',
          detailLabel: '15 mnt',
          isApproved: true,
          aiNote:
              'Kebutuhan kesehatan mendesak diterima. Akses pembayaran dibuka sementara selama 15 menit.',
        ),
      ],
    ),
    const QuotaHistory(
      periodLabel: '17 - 23 Nov',
      usageSummary: 'Rp 380rb / 500rb',
      deltaLabel: 'Sisa 120rb',
      statusLabel: 'Hemat',
      isWithinLimit: true,
      spentLabel: 'Rp 380.000',
      limitLabel: 'Rp 500.000',
      deltaAmountLabel: 'Rp 120.000',
      dailyAverageLabel: 'Rp 54.285',
      progress: 0.76,
      categories: [
        SpendingCategory(
          name: 'Makanan',
          amountLabel: 'Rp 167rb',
          icon: IconsaxPlusBold.reserve,
          percentage: 44,
          color: AppColors.categoryFood,
          softColor: AppColors.categoryFoodSoft,
        ),
        SpendingCategory(
          name: 'Transport',
          amountLabel: 'Rp 91rb',
          icon: IconsaxPlusBold.car,
          percentage: 24,
          color: AppColors.categoryTransport,
          softColor: AppColors.categoryTransportSoft,
        ),
        SpendingCategory(
          name: 'Belanja',
          amountLabel: 'Rp 69rb',
          icon: IconsaxPlusBold.bag_2,
          percentage: 18,
          color: AppColors.categoryShopping,
          softColor: AppColors.categoryShoppingSoft,
        ),
        SpendingCategory(
          name: 'Tagihan',
          amountLabel: 'Rp 53rb',
          icon: IconsaxPlusBold.receipt_2,
          percentage: 14,
          color: AppColors.categoryBills,
          softColor: AppColors.categoryBillsSoft,
        ),
      ],
    ),
  ].obs;

  static const _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];

  List<int> get quickPresets {
    return switch (selectedPeriod.value) {
      QuotaPeriodType.daily => const [30000, 50000, 100000, 150000],
      QuotaPeriodType.weekly => const [200000, 350000, 500000, 1000000],
      QuotaPeriodType.monthly => const [1000000, 2000000, 3000000, 5000000],
      QuotaPeriodType.custom => const [250000, 500000, 1000000, 2000000],
    };
  }

  String get dailyEstimateLabel {
    final amount = currentAmount.value;
    if (amount <= 0) {
      return 'Ketuk angka di atas untuk atur batas';
    }
    return switch (selectedPeriod.value) {
      QuotaPeriodType.daily => 'Berlaku untuk hari ini sampai 23:59',
      QuotaPeriodType.weekly =>
        'Setara Rp ${formatThousands((amount / 7).round())} / hari',
      QuotaPeriodType.monthly =>
        'Setara Rp ${formatThousands((amount / 30).round())} / hari',
      QuotaPeriodType.custom => _customDailyEstimate(amount),
    };
  }

  String _customDailyEstimate(int amount) {
    final endDate = customEndDate.value;
    if (endDate == null) {
      return 'Pilih tanggal akhir periode';
    }
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(endDate.year, endDate.month, endDate.day);
    final days = (target.difference(today).inDays + 1).clamp(1, 366);
    return 'Setara Rp ${formatThousands((amount / days).round())} / hari ($days hari)';
  }

  String get periodEndLabel {
    return switch (selectedPeriod.value) {
      QuotaPeriodType.daily => 'Hari ini, 23:59',
      QuotaPeriodType.weekly => '7 hari ke depan',
      QuotaPeriodType.monthly => '30 hari ke depan',
      QuotaPeriodType.custom => _formatCustomDate(),
    };
  }

  String _formatCustomDate() {
    final endDate = customEndDate.value;
    if (endDate == null) {
      return 'Pilih tanggal';
    }
    return '${endDate.day} ${_months[endDate.month - 1]} ${endDate.year}';
  }

  String get periodTypeLabel {
    return switch (selectedPeriod.value) {
      QuotaPeriodType.daily => 'Harian',
      QuotaPeriodType.weekly => 'Mingguan',
      QuotaPeriodType.monthly => 'Bulanan',
      QuotaPeriodType.custom => 'Custom',
    };
  }

  void activateQuota() {
    if (currentAmount.value > 0) {
      isQuotaActive.value = true;
    }
  }

  void selectPeriod(QuotaPeriodType type) {
    selectedPeriod.value = type;
  }

  void setCustomEndDate(DateTime date) {
    customEndDate.value = date;
    selectedPeriod.value = QuotaPeriodType.custom;
  }

  void setAmount(int amount) {
    final clamped = amount.clamp(0, 999999999);
    currentAmount.value = clamped;
    final formatted = formatThousands(clamped);
    amountController.value = TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  void onAmountTextChanged(String raw) {
    final digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
    final parsed = int.tryParse(digits) ?? 0;
    currentAmount.value = parsed;
    final formatted = formatThousands(parsed);
    if (formatted != raw) {
      amountController.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }
  }

  String formatThousands(int value) {
    final raw = value.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < raw.length; i++) {
      final remaining = raw.length - i;
      buffer.write(raw[i]);
      if (remaining > 1 && remaining % 3 == 1) {
        buffer.write('.');
      }
    }
    return buffer.toString();
  }

  String formatShortPreset(int value) {
    if (value >= 1000000) {
      final millions = value / 1000000;
      final label = millions == millions.roundToDouble()
          ? millions.toInt().toString()
          : millions.toStringAsFixed(1);
      return '${label}jt';
    }
    return '${value ~/ 1000}rb';
  }

  @override
  void onClose() {
    amountController.dispose();
    super.onClose();
  }
}

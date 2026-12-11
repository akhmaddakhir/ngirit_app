import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../theme/theme.dart';
import '../../../widgets/period_selector.dart';
import '../../../widgets/quota_limit_card.dart';
import '../../../widgets/top_bar.dart';
import '../controllers/quota_controller.dart';

class QuotaView extends GetView<QuotaController> {
  const QuotaView({super.key});

  static const _mainPeriods = [
    (type: QuotaPeriodType.daily, label: 'Harian'),
    (type: QuotaPeriodType.weekly, label: 'Mingguan'),
    (type: QuotaPeriodType.monthly, label: 'Bulanan'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            104,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TopBar(title: 'Jatah'),
              const SizedBox(height: AppSpacing.lg),
              Obx(() {
                final selected = controller.selectedPeriod.value;
                return PeriodSelector(
                  labels: _mainPeriods.map((item) => item.label).toList(),
                  selectedIndex: _mainPeriods.indexWhere(
                    (item) => item.type == selected,
                  ),
                  isCustomSelected: selected == QuotaPeriodType.custom,
                  onSelect: (index) =>
                      controller.selectPeriod(_mainPeriods[index].type),
                  onCustomTap: () =>
                      controller.selectPeriod(QuotaPeriodType.custom),
                );
              }),
              const SizedBox(height: AppSpacing.md),
              Obx(
                () => QuotaLimitCard(
                  amountController: controller.amountController,
                  onAmountChanged: controller.onAmountTextChanged,
                  dailyEstimateLabel: controller.dailyEstimateLabel,
                  presets: controller.quickPresets,
                  activeAmount: controller.currentAmount.value,
                  formatPreset: controller.formatShortPreset,
                  onSelectPreset: controller.setAmount,
                  periodEndLabel: controller.periodEndLabel,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

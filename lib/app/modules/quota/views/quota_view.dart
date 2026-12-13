import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../routes/app_pages.dart';
import '../../../theme/theme.dart';
import '../../../widgets/active_quota_card.dart';
import '../../../widgets/confirm_popup.dart';
import '../../../widgets/date_picker_sheet.dart';
import '../../../widgets/empty_state_card.dart';
import '../../../widgets/period_selector.dart';
import '../../../widgets/quota_history_list.dart';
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

  Future<void> _pickCustomDate(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final pickedDate = await DatePickerSheet.show(
      context,
      title: 'Tanggal Berakhir',
      initialDate:
          controller.customEndDate.value ?? today.add(const Duration(days: 7)),
      minimumDate: today,
      maximumDate: today.add(const Duration(days: 365)),
    );
    if (pickedDate != null) {
      controller.setCustomEndDate(pickedDate);
    }
  }

  Future<void> _confirmActivateQuota(BuildContext context) async {
    final amountText = controller.formatThousands(
      controller.currentAmount.value,
    );
    final confirmed = await ConfirmPopup.show(
      context,
      icon: IconsaxPlusLinear.lock_1,
      title: 'Aktifkan jatah Rp $amountText?',
      message:
          'Batas jatah akan terkunci sampai periode berakhir (${controller.periodEndLabel}).',
      confirmLabel: 'Aktifkan',
    );
    if (confirmed) {
      controller.activateQuota();
    }
  }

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
                if (controller.isQuotaActive.value) {
                  return ActiveQuotaCard(
                    amountText: controller.formatThousands(
                      controller.currentAmount.value,
                    ),
                    periodTypeLabel: controller.periodTypeLabel,
                    dailyEstimateLabel: controller.dailyEstimateLabel,
                    periodEndLabel: controller.periodEndLabel,
                  );
                }

                final selected = controller.selectedPeriod.value;
                return Column(
                  children: [
                    PeriodSelector(
                      labels: _mainPeriods.map((item) => item.label).toList(),
                      selectedIndex: _mainPeriods.indexWhere(
                        (item) => item.type == selected,
                      ),
                      isCustomSelected: selected == QuotaPeriodType.custom,
                      onSelect: (index) =>
                          controller.selectPeriod(_mainPeriods[index].type),
                      onCustomTap: () => _pickCustomDate(context),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    QuotaLimitCard(
                      amountController: controller.amountController,
                      onAmountChanged: controller.onAmountTextChanged,
                      dailyEstimateLabel: controller.dailyEstimateLabel,
                      presets: controller.quickPresets,
                      activeAmount: controller.currentAmount.value,
                      formatPreset: controller.formatShortPreset,
                      onSelectPreset: controller.setAmount,
                      periodEndLabel: controller.periodEndLabel,
                      onActivateTap: () => _confirmActivateQuota(context),
                    ),
                  ],
                );
              }),
              const SizedBox(height: AppSpacing.xl),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Catatan Jatah',
                    style: AppTypography.titleMedium,
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => Get.toNamed(Routes.quotaHistory),
                    child: Text(
                      'Lihat semua',
                      style: AppTypography.labelMedium.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Obx(() {
                if (controller.periodHistory.isEmpty) {
                  return const EmptyStateCard(
                    icon: IconsaxPlusLinear.calendar_1,
                    title: 'Belum ada catatan jatah',
                    message:
                        'Riwayat periode jatah yang sudah selesai akan tersimpan di sini.',
                  );
                }
                return QuotaHistoryList(
                  items: controller.periodHistory.toList(),
                  onItemTap: (item) =>
                      Get.toNamed(Routes.quotaDetail, arguments: item),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../routes/app_pages.dart';
import '../../../theme/theme.dart';
import '../../../widgets/empty_state_card.dart';
import '../../../widgets/negotiate_history_list.dart';
import '../controllers/negotiate_controller.dart';

enum _NegotiateHistoryFilter { all, approved, rejected }

class NegotiateHistoryView extends StatefulWidget {
  const NegotiateHistoryView({super.key});

  @override
  State<NegotiateHistoryView> createState() => _NegotiateHistoryViewState();
}

class _NegotiateHistoryViewState extends State<NegotiateHistoryView> {
  _NegotiateHistoryFilter _selectedFilter = _NegotiateHistoryFilter.all;

  static const _filters = [
    (type: _NegotiateHistoryFilter.all, label: 'Semua'),
    (type: _NegotiateHistoryFilter.approved, label: 'Disetujui'),
    (type: _NegotiateHistoryFilter.rejected, label: 'Ditolak'),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NegotiateController>();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: Get.back,
                    child: const SizedBox(
                      width: 36,
                      height: 44,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 20,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      'Riwayat Nego',
                      style: AppTypography.titleLarge.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  for (var i = 0; i < _filters.length; i++) ...[
                    GestureDetector(
                      onTap: () =>
                          setState(() => _selectedFilter = _filters[i].type),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: _selectedFilter == _filters[i].type
                              ? AppColors.textPrimary
                              : AppColors.surface,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusPill,
                          ),
                        ),
                        child: Text(
                          _filters[i].label,
                          style: AppTypography.labelMedium.copyWith(
                            fontWeight: FontWeight.w600,
                            color: _selectedFilter == _filters[i].type
                                ? AppColors.textOnPrimary
                                : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                    if (i < _filters.length - 1)
                      const SizedBox(width: AppSpacing.xs),
                  ],
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Obx(() {
                final filtered = switch (_selectedFilter) {
                  _NegotiateHistoryFilter.all =>
                    controller.requestHistory.toList(),
                  _NegotiateHistoryFilter.approved => controller.requestHistory
                      .where((item) => item.isApproved)
                      .toList(),
                  _NegotiateHistoryFilter.rejected => controller.requestHistory
                      .where((item) => !item.isApproved)
                      .toList(),
                };

                if (filtered.isEmpty) {
                  return const EmptyStateCard(
                    icon: IconsaxPlusLinear.key,
                    title: 'Belum ada riwayat',
                    message:
                        'Tidak ada pengajuan nego untuk filter yang dipilih.',
                  );
                }

                return NegotiateHistoryList(
                  items: filtered,
                  onItemTap: (item) =>
                      Get.toNamed(Routes.negotiateDetail, arguments: item),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

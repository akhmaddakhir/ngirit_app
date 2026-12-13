import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../models/quota_history.dart';
import '../../../routes/app_pages.dart';
import '../../../theme/theme.dart';
import '../../../widgets/negotiate_history_list.dart';
import '../../../widgets/quota_period_summary_card.dart';
import '../../../widgets/spending_category_card.dart';

class QuotaDetailView extends StatelessWidget {
  const QuotaDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final item = Get.arguments as QuotaHistory;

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
                      'Detail Jatah',
                      style: AppTypography.titleLarge.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              QuotaPeriodSummaryCard(item: item),
              if (item.categories.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.xl),
                Text(
                  'Rincian Pengeluaran',
                  style: AppTypography.titleMedium.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                for (var i = 0; i < item.categories.length; i++) ...[
                  SpendingCategoryCard(category: item.categories[i]),
                  if (i < item.categories.length - 1)
                    const SizedBox(height: AppSpacing.sm),
                ],
              ],
              if (item.negotiations.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.xl),
                Text(
                  'Riwayat Nego',
                  style: AppTypography.titleMedium.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                NegotiateHistoryList(
                  items: item.negotiations,
                  onItemTap: (nego) =>
                      Get.toNamed(Routes.negotiateDetail, arguments: nego),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

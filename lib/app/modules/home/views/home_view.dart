import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../theme/theme.dart';
import '../../../widgets/empty_state_card.dart';
import '../../../widgets/quota_card.dart';
import '../../../widgets/spending_category_card.dart';
import '../../../widgets/top_bar.dart';
import '../../navigation/controllers/navigation_controller.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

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
              Obx(
                () => TopBar(
                  title: controller.userName.value,
                  subtitle: controller.greeting,
                  showProfile: true,
                  onProfileTap: () =>
                      Get.find<NavigationController>().selectTab(3),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Obx(() {
                final hideBalance = controller.isBalanceHidden.value;
                return QuotaCard(
                  remainingAmount: hideBalance
                      ? 'Rp ••••••'
                      : controller.remainingAmount.value,
                  usedAmount: hideBalance
                      ? 'Rp ••••••'
                      : controller.usedAmount.value,
                  periodUntil: controller.periodUntil.value,
                  progress: controller.usageProgress.value,
                  isBalanceHidden: hideBalance,
                  onToggleBalanceVisibility: controller.toggleBalanceVisibility,
                );
              }),
              const SizedBox(height: AppSpacing.xl),
              const Text(
                'Ringkasan Pengeluaran',
                style: AppTypography.titleMedium,
              ),
              const SizedBox(height: AppSpacing.sm),
              Obx(() {
                if (controller.spendingCategories.isEmpty) {
                  return const EmptyStateCard(
                    icon: IconsaxPlusLinear.receipt_2,
                    title: 'Belum ada pengeluaran',
                    message:
                        'Transaksi e-wallet selama periode aktif akan muncul otomatis di sini.',
                    actionLabel: 'Atur Jatah',
                  );
                }
                return Column(
                  children: [
                    for (var i = 0; i < controller.spendingCategories.length; i++) ...[
                      SpendingCategoryCard(
                        category: controller.spendingCategories[i],
                      ),
                      if (i < controller.spendingCategories.length - 1)
                        const SizedBox(height: AppSpacing.sm),
                    ],
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

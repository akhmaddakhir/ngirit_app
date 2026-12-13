import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../theme/theme.dart';
import '../../../widgets/empty_state_card.dart';
import '../../../widgets/notification_list.dart';
import '../controllers/notifications_controller.dart';

class NotificationsView extends GetView<NotificationsController> {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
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
                    child: SizedBox(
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
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      'Notifikasi',
                      style: AppTypography.titleLarge.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Obx(() {
                    if (!controller.hasUnread) {
                      return const SizedBox.shrink();
                    }
                    return GestureDetector(
                      onTap: controller.markAllAsRead,
                      behavior: HitTestBehavior.opaque,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.xs,
                          vertical: AppSpacing.xs,
                        ),
                        child: Text(
                          'Baca semua',
                          style: AppTypography.labelMedium.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              Obx(() {
                final today = controller.todayItems;
                final earlier = controller.earlierItems;

                if (today.isEmpty && earlier.isEmpty) {
                  return const EmptyStateCard(
                    icon: IconsaxPlusLinear.notification,
                    title: 'Belum ada notifikasi',
                    message:
                        'Peringatan jatah, blokir transaksi, dan status izin akan muncul di sini.',
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (today.isNotEmpty) ...[
                      Text(
                        'Hari ini',
                        style: AppTypography.titleMedium.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      NotificationList(
                        items: today,
                        onItemTap: (item) => controller.markAsRead(item.id),
                      ),
                    ],
                    if (today.isNotEmpty && earlier.isNotEmpty)
                      const SizedBox(height: AppSpacing.xl),
                    if (earlier.isNotEmpty) ...[
                      Text(
                        'Sebelumnya',
                        style: AppTypography.titleMedium.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      NotificationList(
                        items: earlier,
                        onItemTap: (item) => controller.markAsRead(item.id),
                      ),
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

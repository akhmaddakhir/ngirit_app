import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../theme/theme.dart';
import '../controllers/permission_controller.dart';

class PermissionView extends GetView<PermissionController> {
  const PermissionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.xl,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - (AppSpacing.xl * 2),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Aktifkan Izin Akses',
                    textAlign: TextAlign.center,
                    style: AppTypography.greeting.copyWith(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                    ),
                    child: Text(
                      'Ngirit butuh 3 izin ini agar penguncian QRIS dan transfer berjalan otomatis.',
                      textAlign: TextAlign.center,
                      style: AppTypography.bodyMedium.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        height: 1.45,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusLg + 4,
                      ),
                      boxShadow: AppSpacing.floatingShadow,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusLg + 4,
                      ),
                      child: Material(
                        type: MaterialType.transparency,
                        child: Obx(
                          () => Column(
                            children: [
                              _PermissionRow(
                                icon: IconsaxPlusLinear.lock_1,
                                title: 'Aksesibilitas',
                                description:
                                    'Menahan pembayaran QRIS & transfer saat jatah habis.',
                                isGranted:
                                    controller.accessibilityGranted.value,
                                onTap: controller.toggleAccessibility,
                              ),
                              const Padding(
                                padding: EdgeInsets.only(
                                  left: 68,
                                  right: AppSpacing.md,
                                ),
                                child: Divider(),
                              ),
                              _PermissionRow(
                                icon: IconsaxPlusLinear.mobile,
                                title: 'Akses Penggunaan',
                                description:
                                    'Mendeteksi aplikasi e-wallet yang sedang dibuka.',
                                isGranted: controller.usageAccessGranted.value,
                                onTap: controller.toggleUsageAccess,
                              ),
                              const Padding(
                                padding: EdgeInsets.only(
                                  left: 68,
                                  right: AppSpacing.md,
                                ),
                                child: Divider(),
                              ),
                              _PermissionRow(
                                icon: IconsaxPlusLinear.notification,
                                title: 'Notifikasi',
                                description:
                                    'Mengirim pengingat saat sisa jatah menipis.',
                                isGranted: controller.notificationGranted.value,
                                onTap: controller.toggleNotification,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Obx(() {
                    final count = controller.grantedCount;
                    final ready = controller.allGranted;
                    return Column(
                      children: [
                        Text(
                          '$count dari 3 izin aktif',
                          style: AppTypography.caption.copyWith(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: ready
                                ? AppColors.primary
                                : AppColors.textTertiary,
                            fontFeatures: AppTypography.tabularNumbers,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: ready ? controller.continueToApp : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.textPrimary,
                              foregroundColor: AppColors.textOnPrimary,
                              disabledBackgroundColor: AppColors.border,
                              disabledForegroundColor: AppColors.textTertiary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusPill,
                                ),
                              ),
                            ),
                            child: const Text('Lanjutkan'),
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PermissionRow extends StatelessWidget {
  const _PermissionRow({
    required this.icon,
    required this.title,
    required this.description,
    required this.isGranted,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String description;
  final bool isGranted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final iconColor = isGranted ? AppColors.primary : AppColors.textPrimary;
    final iconBg = isGranted ? AppColors.primarySoft : AppColors.background;

    return InkWell(
      onTap: onTap,
      splashFactory: NoSplash.splashFactory,
      highlightColor: AppColors.background.withValues(alpha: 0.7),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 14,
        ),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Icon(
                  icon,
                  size: 19,
                  color: iconColor,
                  shadows: AppSpacing.boldIconStroke(iconColor),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.bodyLarge.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: AppTypography.caption.copyWith(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                      height: 1.35,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            isGranted
                ? const Icon(
                    IconsaxPlusBold.tick_circle,
                    size: 22,
                    color: AppColors.primary,
                  )
                : Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusPill,
                      ),
                    ),
                    child: Text(
                      'Aktifkan',
                      style: AppTypography.caption.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}

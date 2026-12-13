import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../theme/theme.dart';

class ActiveNegotiateCard extends StatelessWidget {
  const ActiveNegotiateCard({
    super.key,
    required this.countdownText,
    required this.progress,
    required this.reason,
    this.onLockNowTap,
  });

  final String countdownText;
  final double progress;
  final String reason;
  final VoidCallback? onLockNowTap;

  static const int _tickCount = 30;

  @override
  Widget build(BuildContext context) {
    final activeTicks = (progress.clamp(0.0, 1.0) * _tickCount).round();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.xl,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg + 4),
        boxShadow: AppSpacing.floatingShadow,
      ),
      child: Column(
        children: [
          Text(
            'Izin Darurat Aktif',
            style: AppTypography.caption.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            countdownText,
            style: AppTypography.displayAmount.copyWith(
              fontSize: 44,
              letterSpacing: -1.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Sisa waktu akses QRIS & transfer',
            style: AppTypography.caption.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            height: 18,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(_tickCount, (index) {
                final isActive = index < activeTicks;
                return Container(
                  width: 2.5,
                  height: isActive ? 18 : 12,
                  decoration: BoxDecoration(
                    color: isActive
                        ? AppColors.primary
                        : AppColors.border.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(2),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const Divider(),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                child: const Center(
                  child: Icon(
                    IconsaxPlusBold.key,
                    size: 17,
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Alasan disetujui',
                      style: AppTypography.caption.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppColors.textTertiary,
                      ),
                    ),
                    Text(
                      reason,
                      style: AppTypography.labelLarge.copyWith(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: onLockNowTap ?? () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.textPrimary,
                foregroundColor: AppColors.textOnPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                ),
              ),
              icon: Icon(
                IconsaxPlusLinear.lock_1,
                size: 18,
                shadows: AppSpacing.boldIconStroke(
                  AppColors.textOnPrimary,
                  offset: 0.25,
                ),
              ),
              label: const Text('Kunci Kembali Sekarang'),
            ),
          ),
        ],
      ),
    );
  }
}

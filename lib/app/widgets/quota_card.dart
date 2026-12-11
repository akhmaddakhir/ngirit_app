import 'package:flutter/material.dart';

import '../theme/theme.dart';

class QuotaCard extends StatelessWidget {
  const QuotaCard({
    super.key,
    required this.remainingAmount,
    required this.usedAmount,
    required this.periodUntil,
    this.progress = 0,
  });

  final String remainingAmount;
  final String usedAmount;
  final String periodUntil;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final clampedProgress = progress.clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: AppSpacing.radiusLg,
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: 0.78,
                  child: Container(color: AppColors.textPrimary),
                ),
              ),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              child: Container(
                width: double.infinity,
                color: AppColors.primaryMuted,
                padding: AppSpacing.cardPadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Uang Tersisa',
                      style: AppTypography.bodyMedium.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppColors.textOnPrimary.withValues(alpha: 0.92),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      remainingAmount,
                      style: AppTypography.displayAmount.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textOnPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusPill,
                      ),
                      child: LinearProgressIndicator(
                        value: clampedProgress,
                        minHeight: 8,
                        backgroundColor: AppColors.textOnPrimary.withValues(
                          alpha: 0.22,
                        ),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.textOnPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        FractionallySizedBox(
          widthFactor: 0.78,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.md,
            ),
            decoration: const BoxDecoration(
              color: AppColors.textPrimary,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(AppSpacing.radiusLg),
              ),
            ),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          usedAmount,
                          style: AppTypography.labelLarge.copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColors.textOnPrimary,
                            fontFeatures: AppTypography.tabularNumbers,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          'Uang Terpakai',
                          style: AppTypography.caption.copyWith(
                            fontWeight: FontWeight.w400,
                            color: AppColors.textOnPrimary.withValues(
                              alpha: 0.65,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  VerticalDivider(
                    width: AppSpacing.lg,
                    thickness: 0.5,
                    color: AppColors.textOnPrimary.withValues(alpha: 0.2),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          periodUntil,
                          style: AppTypography.labelLarge.copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColors.textOnPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          'Sampai',
                          style: AppTypography.caption.copyWith(
                            fontWeight: FontWeight.w400,
                            color: AppColors.textOnPrimary.withValues(
                              alpha: 0.65,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

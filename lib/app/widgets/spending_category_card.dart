import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../models/spending_category.dart';
import '../theme/theme.dart';

class SpendingCategoryCard extends StatelessWidget {
  const SpendingCategoryCard({
    super.key,
    required this.category,
    this.onTap,
  });

  final SpendingCategory category;
  final VoidCallback? onTap;

  static const int _tickCount = 26;

  @override
  Widget build(BuildContext context) {
    final clampedPercent = category.percentage.clamp(0, 100);
    final activeTicks = (clampedPercent / 100 * _tickCount).round();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm + 2,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: category.softColor,
              ),
              child: Center(
                child: PhosphorIcon(
                  category.icon,
                  size: 20,
                  color: category.color,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            SizedBox(
              width: 92,
              child: Text(
                category.name,
                style: AppTypography.bodyLarge.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: SizedBox(
                height: 24,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(_tickCount, (index) {
                    final isActive = index < activeTicks;
                    return Container(
                      width: 2,
                      height: 24,
                      decoration: BoxDecoration(
                        color: isActive
                            ? category.color.withValues(alpha: 0.78)
                            : AppColors.border.withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(1),
                      ),
                    );
                  }),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            SizedBox(
              width: 40,
              child: Text(
                '$clampedPercent%',
                textAlign: TextAlign.right,
                style: AppTypography.bodyMedium.copyWith(
                  fontWeight: FontWeight.w500,
                  fontFeatures: AppTypography.tabularNumbers,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

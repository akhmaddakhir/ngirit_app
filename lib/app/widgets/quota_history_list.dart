import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../models/quota_history.dart';
import '../theme/theme.dart';

class QuotaHistoryList extends StatelessWidget {
  const QuotaHistoryList({
    super.key,
    required this.items,
    this.onItemTap,
  });

  final List<QuotaHistory> items;
  final ValueChanged<QuotaHistory>? onItemTap;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(AppSpacing.radiusLg + 4);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: borderRadius,
        boxShadow: AppSpacing.floatingShadow,
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: Material(
          type: MaterialType.transparency,
          child: Column(
            children: [
              for (var i = 0; i < items.length; i++) ...[
                _QuotaHistoryRow(
                  item: items[i],
                  onTap: onItemTap == null ? null : () => onItemTap!(items[i]),
                ),
                if (i < items.length - 1)
                  const Padding(
                    padding: EdgeInsets.only(left: 72, right: AppSpacing.md),
                    child: Divider(),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _QuotaHistoryRow extends StatelessWidget {
  const _QuotaHistoryRow({
    required this.item,
    this.onTap,
  });

  final QuotaHistory item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final badgeBg = item.isWithinLimit
        ? AppColors.primarySoft
        : AppColors.warningSoft;
    final accentColor = item.isWithinLimit
        ? AppColors.primary
        : AppColors.warningText;
    final icon = item.isWithinLimit
        ? IconsaxPlusBold.tick_circle
        : IconsaxPlusBold.key;

    return InkWell(
      onTap: onTap,
      splashFactory: NoSplash.splashFactory,
      highlightColor: AppColors.background.withValues(alpha: 0.7),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm + 2,
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: badgeBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(child: Icon(icon, size: 18, color: accentColor)),
            ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.periodLabel,
                  style: AppTypography.bodyLarge.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  item.usageSummary,
                  style: AppTypography.caption.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppColors.textSecondary,
                    fontFeatures: AppTypography.tabularNumbers,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                item.deltaLabel,
                style: AppTypography.labelLarge.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: accentColor,
                  fontFeatures: AppTypography.tabularNumbers,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                item.statusLabel,
                style: AppTypography.caption.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSecondary,
                ),
              ),
              ],
            ),
            const SizedBox(width: AppSpacing.xs),
            Icon(
              IconsaxPlusLinear.arrow_right_3,
              size: 14,
              color: AppColors.textTertiary,
              shadows: AppSpacing.boldIconStroke(AppColors.textTertiary),
            ),
          ],
        ),
      ),
    );
  }
}

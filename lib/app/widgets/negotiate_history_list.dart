import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../models/negotiate_history.dart';
import '../theme/theme.dart';

class NegotiateHistoryList extends StatelessWidget {
  const NegotiateHistoryList({
    super.key,
    required this.items,
    this.onItemTap,
  });

  final List<NegotiateHistory> items;
  final ValueChanged<NegotiateHistory>? onItemTap;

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
                _NegotiateHistoryRow(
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

class _NegotiateHistoryRow extends StatelessWidget {
  const _NegotiateHistoryRow({
    required this.item,
    this.onTap,
  });

  final NegotiateHistory item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tintBg = item.isApproved
        ? AppColors.primarySoft
        : AppColors.dangerSoft;
    final accentColor = item.isApproved
        ? AppColors.primary
        : AppColors.dangerText;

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
                color: tintBg,
                borderRadius: BorderRadius.circular(12),
                image: item.photo != null
                    ? DecorationImage(image: item.photo!, fit: BoxFit.cover)
                    : null,
              ),
              child: item.photo == null
                  ? Center(
                      child: Icon(
                        IconsaxPlusBold.camera,
                        size: 18,
                        color: accentColor,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.reason,
                    style: AppTypography.bodyLarge.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.dateLabel,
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
                  item.statusLabel,
                  style: AppTypography.labelLarge.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: accentColor,
                  ),
                ),
                if (item.detailLabel != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    item.detailLabel!,
                    style: AppTypography.caption.copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppColors.textSecondary,
                      fontFeatures: AppTypography.tabularNumbers,
                    ),
                  ),
                ],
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

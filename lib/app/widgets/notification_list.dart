import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../models/app_notification.dart';
import '../theme/theme.dart';

class NotificationList extends StatelessWidget {
  const NotificationList({
    super.key,
    required this.items,
    this.onItemTap,
  });

  final List<AppNotification> items;
  final ValueChanged<AppNotification>? onItemTap;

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
                _NotificationRow(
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

class _NotificationRow extends StatelessWidget {
  const _NotificationRow({
    required this.item,
    this.onTap,
  });

  final AppNotification item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final (icon, bgColor, iconColor) = switch (item.category) {
      NotificationCategory.quotaWarning => (
        IconsaxPlusBold.warning_2,
        AppColors.warningSoft,
        AppColors.warningText,
      ),
      NotificationCategory.blockEvent => (
        IconsaxPlusBold.shield_cross,
        AppColors.dangerSoft,
        AppColors.dangerText,
      ),
      NotificationCategory.negotiateStatus => (
        IconsaxPlusBold.key,
        AppColors.primarySoft,
        AppColors.primary,
      ),
      NotificationCategory.periodSummary => (
        IconsaxPlusBold.tick_circle,
        AppColors.primarySoft,
        AppColors.primary,
      ),
    };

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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Icon(icon, size: 21, color: iconColor),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          style: AppTypography.bodyLarge.copyWith(
                            fontSize: 15,
                            fontWeight: item.isUnread
                                ? FontWeight.w700
                                : FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        item.timeLabel,
                        style: AppTypography.caption.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AppColors.textTertiary,
                          fontFeatures: AppTypography.tabularNumbers,
                        ),
                      ),
                      if (item.isUnread) ...[
                        const SizedBox(width: 6),
                        Container(
                          width: 7,
                          height: 7,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    item.body,
                    style: AppTypography.bodyMedium.copyWith(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      height: 1.35,
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

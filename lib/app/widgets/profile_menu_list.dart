import 'package:flutter/material.dart';

import '../theme/theme.dart';

class ProfileMenuItem {
  const ProfileMenuItem({
    required this.title,
    required this.icon,
    this.trailingText,
    this.onTap,
    this.showChevron = true,
  });

  final String title;
  final IconData icon;
  final String? trailingText;
  final VoidCallback? onTap;
  final bool showChevron;
}

class ProfileMenuList extends StatelessWidget {
  const ProfileMenuList({super.key, required this.items});

  final List<ProfileMenuItem> items;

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
                _ProfileMenuRow(item: items[i]),
                if (i < items.length - 1)
                  const Padding(
                    padding: EdgeInsets.only(left: 64, right: AppSpacing.md),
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

class _ProfileMenuRow extends StatelessWidget {
  const _ProfileMenuRow({required this.item});

  final ProfileMenuItem item;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: item.onTap,
      splashFactory: NoSplash.splashFactory,
      highlightColor: AppColors.background.withValues(alpha: 0.7),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              ),
              child: Center(
                child: Icon(
                  item.icon,
                  size: 19,
                  color: AppColors.textPrimary,
                  shadows: AppSpacing.boldIconStroke(AppColors.textPrimary),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                item.title,
                style: AppTypography.bodyLarge.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (item.trailingText != null) ...[
              const SizedBox(width: AppSpacing.xs),
              Text(
                item.trailingText!,
                style: AppTypography.caption.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.textTertiary,
                  fontFeatures: AppTypography.tabularNumbers,
                ),
              ),
            ],
            if (item.showChevron) ...[
              const SizedBox(width: AppSpacing.xs),
              const Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: AppColors.textTertiary,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../models/negotiate_history.dart';
import '../theme/theme.dart';

class NegotiateDetailCard extends StatelessWidget {
  const NegotiateDetailCard({super.key, required this.item});

  final NegotiateHistory item;

  @override
  Widget build(BuildContext context) {
    final accentColor = item.isApproved
        ? AppColors.primary
        : AppColors.dangerText;
    final badgeBg = item.isApproved
        ? AppColors.primarySoft
        : AppColors.dangerSoft;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg + 4),
        boxShadow: AppSpacing.floatingShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              color: badgeBg,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              image: item.photo != null
                  ? DecorationImage(image: item.photo!, fit: BoxFit.cover)
                  : null,
            ),
            child: item.photo == null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        IconsaxPlusBold.camera,
                        size: 32,
                        color: accentColor,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Foto bukti langsung',
                        style: AppTypography.caption.copyWith(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: accentColor,
                        ),
                      ),
                    ],
                  )
                : null,
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                ),
                child: Text(
                  item.statusLabel,
                  style: AppTypography.caption.copyWith(
                    fontWeight: FontWeight.w700,
                    color: accentColor,
                  ),
                ),
              ),
              if (item.detailLabel != null) ...[
                const SizedBox(width: AppSpacing.xs),
                Text(
                  '· ${item.detailLabel!}',
                  style: AppTypography.caption.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                    fontFeatures: AppTypography.tabularNumbers,
                  ),
                ),
              ],
              const Spacer(),
              Text(
                item.dateLabel,
                style: AppTypography.caption.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textTertiary,
                  fontFeatures: AppTypography.tabularNumbers,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Alasan',
            style: AppTypography.caption.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            item.reason,
            style: AppTypography.titleLarge.copyWith(
              fontSize: 19,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (item.aiNote != null) ...[
            const SizedBox(height: AppSpacing.lg),
            const Divider(),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Catatan Evaluasi',
              style: AppTypography.caption.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              item.aiNote!,
              style: AppTypography.bodyMedium.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                height: 1.45,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}


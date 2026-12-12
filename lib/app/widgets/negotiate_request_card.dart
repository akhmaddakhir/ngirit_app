import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../theme/theme.dart';

class NegotiateRequestCard extends StatelessWidget {
  const NegotiateRequestCard({
    super.key,
    required this.reasonController,
    this.onCaptureTap,
    this.onSubmitTap,
  });

  final TextEditingController reasonController;
  final VoidCallback? onCaptureTap;
  final VoidCallback? onSubmitTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg + 4),
        boxShadow: AppSpacing.floatingShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: onCaptureTap,
            child: Container(
              width: double.infinity,
              height: 164,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primarySoft,
                    ),
                    child: const Center(
                      child: Icon(
                        IconsaxPlusBold.camera,
                        size: 24,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Ambil Foto Live',
                    style: AppTypography.bodyLarge.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Foto kondisi langsung untuk verifikasi',
                    style: AppTypography.caption.copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const Text('Alasan Mendesak', style: AppTypography.labelMedium),
          const SizedBox(height: AppSpacing.xs),
          TextField(
            controller: reasonController,
            maxLines: 3,
            textInputAction: TextInputAction.done,
            style: AppTypography.bodyLarge.copyWith(fontSize: 15),
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.background,
              hintText: 'Jelaskan keadaan daruratmu secara singkat...',
              hintStyle: AppTypography.bodyMedium.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: onSubmitTap ?? () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.textPrimary,
                foregroundColor: AppColors.textOnPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                ),
              ),
              child: const Text('Ajukan Izin'),
            ),
          ),
        ],
      ),
    );
  }
}

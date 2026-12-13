import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../theme/theme.dart';

class QuotaCard extends StatelessWidget {
  const QuotaCard({
    super.key,
    required this.remainingAmount,
    required this.usedAmount,
    required this.periodUntil,
    this.progress = 0,
    this.isBalanceHidden = false,
    this.onToggleBalanceVisibility,
  });

  final String remainingAmount;
  final String usedAmount;
  final String periodUntil;
  final double progress;
  final bool isBalanceHidden;
  final VoidCallback? onToggleBalanceVisibility;

  static const int _tickCount = 32;

  @override
  Widget build(BuildContext context) {
    final clampedProgress = progress.clamp(0.0, 1.0);
    final activeTicks = (clampedProgress * _tickCount).round();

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
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg + 4),
                boxShadow: AppSpacing.floatingShadow,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg + 4),
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                      colors: [AppColors.primary, AppColors.primaryMuted],
                    ),
                  ),
                  child: CustomPaint(
                    painter: _CardArcPainter(),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.lg,
                        AppSpacing.lg,
                        AppSpacing.lg,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Uang Tersisa',
                            style: AppTypography.bodyMedium.copyWith(
                              fontWeight: FontWeight.w400,
                              color: AppColors.textOnPrimary.withValues(
                                alpha: 0.85,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Row(
                            children: [
                              Flexible(
                                child: Text.rich(
                                  remainingAmount.startsWith('Rp ')
                                      ? TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'Rp ',
                                              style: AppTypography.titleLarge
                                                  .copyWith(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.w500,
                                                    color: AppColors
                                                        .textOnPrimary
                                                        .withValues(
                                                          alpha: 0.82,
                                                        ),
                                                  ),
                                            ),
                                            TextSpan(
                                              text: remainingAmount.substring(
                                                3,
                                              ),
                                            ),
                                          ],
                                        )
                                      : TextSpan(text: remainingAmount),
                                  style: AppTypography.displayAmount.copyWith(
                                    fontSize: 38,
                                    letterSpacing: -1.1,
                                    color: AppColors.textOnPrimary,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (onToggleBalanceVisibility != null) ...[
                                const SizedBox(width: 4),
                                GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: onToggleBalanceVisibility,
                                  child: Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      6,
                                      8,
                                      6,
                                      4,
                                    ),
                                    child: Icon(
                                      isBalanceHidden
                                          ? IconsaxPlusLinear.eye_slash
                                          : IconsaxPlusLinear.eye,
                                      size: 20,
                                      color: AppColors.textOnPrimary,
                                      shadows: AppSpacing.boldIconStroke(
                                        AppColors.textOnPrimary,
                                        offset: 0.25,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ],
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
                                        ? AppColors.textOnPrimary
                                        : AppColors.textOnPrimary.withValues(
                                            alpha: 0.28,
                                          ),
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                );
                              }),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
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
                            fontWeight: FontWeight.w600,
                            color: AppColors.textOnPrimary,
                            fontFeatures: AppTypography.tabularNumbers,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Uang Terpakai',
                          style: AppTypography.caption.copyWith(
                            fontWeight: FontWeight.w400,
                            color: AppColors.textOnPrimary.withValues(
                              alpha: 0.62,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  VerticalDivider(
                    width: AppSpacing.xxl,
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
                            fontWeight: FontWeight.w600,
                            color: AppColors.textOnPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Sampai',
                          style: AppTypography.caption.copyWith(
                            fontWeight: FontWeight.w400,
                            color: AppColors.textOnPrimary.withValues(
                              alpha: 0.62,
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

class _CardArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final outerPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = AppColors.textOnPrimary.withValues(alpha: 0.14);

    final innerPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..color = AppColors.textOnPrimary.withValues(alpha: 0.08);

    final center = Offset(size.width + 12, size.height * 0.25);
    canvas.drawCircle(center, 118, outerPaint);
    canvas.drawCircle(center, 82, innerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

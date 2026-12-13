import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../theme/theme.dart';

class QuotaLimitCard extends StatefulWidget {
  const QuotaLimitCard({
    super.key,
    required this.amountController,
    required this.onAmountChanged,
    required this.dailyEstimateLabel,
    required this.presets,
    required this.activeAmount,
    required this.formatPreset,
    required this.onSelectPreset,
    required this.periodEndLabel,
    this.onActivateTap,
  });

  final TextEditingController amountController;
  final ValueChanged<String> onAmountChanged;
  final String dailyEstimateLabel;
  final List<int> presets;
  final int activeAmount;
  final String Function(int) formatPreset;
  final ValueChanged<int> onSelectPreset;
  final String periodEndLabel;
  final VoidCallback? onActivateTap;

  @override
  State<QuotaLimitCard> createState() => _QuotaLimitCardState();
}

class _QuotaLimitCardState extends State<QuotaLimitCard> {
  final _amountFocusNode = FocusNode();

  @override
  void dispose() {
    _amountFocusNode.dispose();
    super.dispose();
  }

  void _focusAmount() {
    _amountFocusNode.requestFocus();
    final length = widget.amountController.text.length;
    widget.amountController.selection = TextSelection.collapsed(offset: length);
  }

  @override
  Widget build(BuildContext context) {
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
            'Batas Pengeluaran',
            style: AppTypography.caption.copyWith(
              fontWeight: FontWeight.w400,
              color: AppColors.textTertiary,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _focusAmount,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Rp',
                  style: AppTypography.titleLarge.copyWith(
                    color: AppColors.textTertiary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 6),
                IntrinsicWidth(
                  child: TextField(
                    controller: widget.amountController,
                    focusNode: _amountFocusNode,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    onChanged: widget.onAmountChanged,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(9),
                    ],
                    style: AppTypography.displayAmount.copyWith(
                      fontSize: 42,
                      letterSpacing: -1.2,
                    ),
                    decoration: const InputDecoration(
                      filled: false,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  IconsaxPlusLinear.edit_2,
                  size: 18,
                  color: AppColors.textTertiary,
                  shadows: AppSpacing.boldIconStroke(AppColors.textTertiary),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            widget.dailyEstimateLabel,
            style: AppTypography.caption.copyWith(
              fontWeight: FontWeight.w400,
              color: AppColors.primary,
              fontFeatures: AppTypography.tabularNumbers,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              for (var i = 0; i < widget.presets.length; i++) ...[
                Expanded(
                  child: GestureDetector(
                    onTap: () => widget.onSelectPreset(widget.presets[i]),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: widget.activeAmount == widget.presets[i]
                            ? AppColors.primarySoft
                            : AppColors.background,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusPill,
                        ),
                      ),
                      child: Text(
                        widget.formatPreset(widget.presets[i]),
                        textAlign: TextAlign.center,
                        style: AppTypography.caption.copyWith(
                          fontWeight: FontWeight.w500,
                          fontFeatures: AppTypography.tabularNumbers,
                          color: widget.activeAmount == widget.presets[i]
                              ? AppColors.primary
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ),
                if (i < widget.presets.length - 1)
                  const SizedBox(width: AppSpacing.xs),
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          const Divider(),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primarySoft,
                ),
                child: const Center(
                  child: Icon(
                    IconsaxPlusBold.calendar_1,
                    size: 16,
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Reset periode',
                    style: AppTypography.caption.copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppColors.textTertiary,
                    ),
                  ),
                  Text(
                    widget.periodEndLabel,
                    style: AppTypography.labelMedium.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: widget.onActivateTap ?? () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.textPrimary,
                foregroundColor: AppColors.textOnPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                ),
              ),
              child: const Text('Aktifkan Jatah'),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../theme/theme.dart';

class PeriodSelector extends StatelessWidget {
  const PeriodSelector({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.isCustomSelected,
    required this.onSelect,
    required this.onCustomTap,
  });

  final List<String> labels;
  final int selectedIndex;
  final bool isCustomSelected;
  final ValueChanged<int> onSelect;
  final VoidCallback onCustomTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 48,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final tabWidth = constraints.maxWidth / labels.length;
                return Stack(
                  children: [
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOutCubic,
                      left: (selectedIndex < 0 ? 0 : selectedIndex) * tabWidth,
                      top: 0,
                      bottom: 0,
                      width: tabWidth,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 180),
                        opacity: isCustomSelected ? 0 : 1,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.textPrimary,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusPill,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Row(
                      children: List.generate(labels.length, (index) {
                        final isSelected =
                            !isCustomSelected && index == selectedIndex;
                        return Expanded(
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => onSelect(index),
                            child: Center(
                              child: Text(
                                labels[index],
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.labelMedium.copyWith(
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                  color: isSelected
                                      ? AppColors.textOnPrimary
                                      : AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
        GestureDetector(
          onTap: onCustomTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isCustomSelected
                  ? AppColors.textPrimary
                  : AppColors.surface,
            ),
            child: Center(
              child: Icon(
                isCustomSelected
                    ? IconsaxPlusBold.calendar_1
                    : IconsaxPlusLinear.calendar_1,
                size: 20,
                color: isCustomSelected
                    ? AppColors.textOnPrimary
                    : AppColors.textPrimary,
                shadows: isCustomSelected
                    ? null
                    : AppSpacing.boldIconStroke(AppColors.textPrimary),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

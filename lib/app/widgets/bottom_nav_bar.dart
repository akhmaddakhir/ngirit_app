import 'package:flutter/material.dart';

import '../theme/theme.dart';

class BottomNavItem {
  const BottomNavItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
}

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  final List<BottomNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  static const Duration _duration = Duration(milliseconds: 280);
  static const Curve _curve = Curves.easeOutCubic;

  @override
  Widget build(BuildContext context) {
    final totalUnits = items.length + 1;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.sm,
        ),
        child: Container(
          height: 64,
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: AppColors.textPrimary,
            borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
            boxShadow: AppSpacing.floatingShadow,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final unitWidth = constraints.maxWidth / totalUnits;
              final activeWidth = unitWidth * 2;

              return Stack(
                children: [
                  AnimatedPositioned(
                    duration: _duration,
                    curve: _curve,
                    left: currentIndex * unitWidth,
                    top: 0,
                    bottom: 0,
                    width: activeWidth,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusPill,
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: List.generate(items.length, (index) {
                      final item = items[index];
                      final isSelected = index == currentIndex;

                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => onTap(index),
                        child: AnimatedContainer(
                          duration: _duration,
                          curve: _curve,
                          width: isSelected ? activeWidth : unitWidth,
                          height: double.infinity,
                          child: Center(
                            child: ClipRect(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    isSelected ? item.activeIcon : item.icon,
                                    size: 20,
                                    color: isSelected
                                        ? AppColors.textPrimary
                                        : AppColors.textOnPrimary.withValues(
                                            alpha: 0.65,
                                          ),
                                    shadows: isSelected
                                        ? null
                                        : AppSpacing.boldIconStroke(
                                            AppColors.textOnPrimary.withValues(
                                              alpha: 0.65,
                                            ),
                                          ),
                                  ),
                                  AnimatedSize(
                                    duration: _duration,
                                    curve: _curve,
                                    child: isSelected
                                        ? Padding(
                                            padding: const EdgeInsets.only(
                                              left: AppSpacing.xs,
                                            ),
                                            child: Text(
                                              item.label,
                                              maxLines: 1,
                                              overflow: TextOverflow.fade,
                                              softWrap: false,
                                              style: AppTypography.labelMedium
                                                  .copyWith(
                                                    color:
                                                        AppColors.textPrimary,
                                                  ),
                                            ),
                                          )
                                        : const SizedBox.shrink(),
                                  ),
                                ],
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
    );
  }
}

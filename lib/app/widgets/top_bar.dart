import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../routes/app_pages.dart';
import '../theme/theme.dart';

class TopBar extends StatelessWidget {
  const TopBar({
    super.key,
    required this.title,
    this.subtitle,
    this.showProfile = false,
    this.onProfileTap,
    this.onNotificationTap,
  });

  final String title;
  final String? subtitle;
  final bool showProfile;
  final VoidCallback? onProfileTap;
  final VoidCallback? onNotificationTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: showProfile ? onProfileTap : null,
            child: Row(
              children: [
                if (showProfile) ...[
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primarySoft,
                      border: Border.all(
                        color: AppColors.primary.withValues(alpha: 0.2),
                      ),
                    ),
                    child: const Center(
                      child: Icon(
                        IconsaxPlusBold.user,
                        size: 22,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (showProfile && subtitle != null) ...[
                        Text(
                          subtitle!,
                          style: AppTypography.bodyMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                      ],
                      Text(
                        title,
                        style: showProfile
                            ? AppTypography.titleMedium
                            : AppTypography.greeting.copyWith(
                                fontSize: 30,
                                letterSpacing: -0.6,
                              ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        GestureDetector(
          onTap:
              onNotificationTap ?? () => Get.toNamed(Routes.notifications),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surface,
              border: Border.all(color: AppColors.border),
            ),
            child: Center(
              child: Icon(
                IconsaxPlusLinear.notification,
                size: 22,
                color: AppColors.textPrimary,
                shadows: AppSpacing.boldIconStroke(AppColors.textPrimary),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

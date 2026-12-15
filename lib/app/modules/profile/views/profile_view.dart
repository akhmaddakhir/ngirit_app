import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../routes/app_pages.dart';
import '../../../theme/theme.dart';
import '../../../widgets/confirm_popup.dart';
import '../../../widgets/profile_header_card.dart';
import '../../../widgets/profile_menu_list.dart';
import '../../../widgets/top_bar.dart';
import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            104,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TopBar(title: 'Profil'),
              const SizedBox(height: AppSpacing.lg),
              Obx(
                () => ProfileHeaderCard(
                  name: controller.userName.value,
                  email: controller.email.value,
                  onEditTap: () => Get.toNamed(Routes.editProfile),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              ProfileMenuList(
                items: [
                  ProfileMenuItem(
                    title: 'Pengaturan',
                    icon: IconsaxPlusLinear.setting_2,
                    onTap: () => Get.toNamed(Routes.settings),
                  ),
                  ProfileMenuItem(
                    title: 'Keamanan',
                    icon: IconsaxPlusLinear.shield_tick,
                    onTap: () => Get.toNamed(Routes.security),
                  ),
                  ProfileMenuItem(
                    title: 'Bantuan & Dukungan',
                    icon: IconsaxPlusLinear.headphone,
                    onTap: () => Get.toNamed(Routes.help),
                  ),
                  const ProfileMenuItem(
                    title: 'Tentang',
                    icon: IconsaxPlusLinear.document_text,
                    trailingText: 'v1.0.0',
                    showChevron: false,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    final confirmed = await ConfirmPopup.show(
                      context,
                      icon: IconsaxPlusLinear.logout,
                      flipIconHorizontal: true,
                      title: 'Keluar dari akun?',
                      message:
                          'Kamu perlu masuk lagi untuk memantau jatah dan riwayat transaksimu.',
                      confirmLabel: 'Keluar',
                      isDestructive: true,
                    );
                    if (confirmed) {
                      Get.offAllNamed(Routes.auth);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.surface,
                    foregroundColor: AppColors.dangerText,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                  ),
                  icon: Transform.flip(
                    flipX: true,
                    child: Icon(
                      IconsaxPlusLinear.logout,
                      size: 18,
                      shadows: AppSpacing.boldIconStroke(AppColors.dangerText),
                    ),
                  ),
                  label: const Text('Keluar Akun'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../theme/theme.dart';
import '../../../widgets/profile_header_card.dart';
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
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../theme/theme.dart';
import '../../../widgets/quota_card.dart';
import '../../../widgets/top_bar.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(
                () => TopBar(
                  greeting: controller.greeting,
                  userName: controller.userName.value,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Obx(
                () => QuotaCard(
                  remainingAmount: controller.remainingAmount.value,
                  usedAmount: controller.usedAmount.value,
                  periodUntil: controller.periodUntil.value,
                  progress: controller.usageProgress.value,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../routes/app_pages.dart';
import '../../../theme/theme.dart';
import '../../../widgets/active_negotiate_card.dart';
import '../../../widgets/confirm_popup.dart';
import '../../../widgets/empty_state_card.dart';
import '../../../widgets/negotiate_history_list.dart';
import '../../../widgets/negotiate_request_card.dart';
import '../../../widgets/top_bar.dart';
import '../controllers/negotiate_controller.dart';

class NegotiateView extends GetView<NegotiateController> {
  const NegotiateView({super.key});

  Future<void> _confirmLockNow(BuildContext context) async {
    final confirmed = await ConfirmPopup.show(
      context,
      icon: IconsaxPlusLinear.lock_1,
      title: 'Kunci kembali sekarang?',
      message:
          'Waktu izin darurat akan diakhiri dan akses QRIS & transfer langsung dikunci lagi.',
      confirmLabel: 'Kunci',
    );
    if (confirmed) {
      controller.endUnlockSession();
    }
  }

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
              const TopBar(title: 'Nego'),
              const SizedBox(height: AppSpacing.lg),
              Obx(() {
                if (controller.isUnlockActive.value) {
                  return ActiveNegotiateCard(
                    countdownText: controller.formattedCountdown,
                    progress: controller.countdownProgress,
                    reason: controller.activeReason.value,
                    onLockNowTap: () => _confirmLockNow(context),
                  );
                }

                final photoPath = controller.capturedPhotoPath.value;
                return NegotiateRequestCard(
                  reasonController: controller.reasonController,
                  capturedPhoto:
                      photoPath == null ? null : FileImage(File(photoPath)),
                  onCaptureTap: controller.captureLivePhoto,
                  onClearPhotoTap: controller.clearCapturedPhoto,
                  onSubmitTap: controller.submitRequest,
                );
              }),
              const SizedBox(height: AppSpacing.xl),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Riwayat Nego',
                    style: AppTypography.titleMedium,
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => Get.toNamed(Routes.negotiateHistory),
                    child: Text(
                      'Lihat semua',
                      style: AppTypography.labelMedium.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Obx(() {
                if (controller.requestHistory.isEmpty) {
                  return const EmptyStateCard(
                    icon: IconsaxPlusLinear.key,
                    title: 'Belum ada riwayat nego',
                    message:
                        'Pengajuan izin darurat yang pernah kamu kirim akan tampil di sini.',
                  );
                }
                return NegotiateHistoryList(
                  items: controller.requestHistory.toList(),
                  onItemTap: (item) =>
                      Get.toNamed(Routes.negotiateDetail, arguments: item),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

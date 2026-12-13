import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../theme/theme.dart';
import '../../../widgets/faq_list_card.dart';
import '../../../widgets/profile_menu_list.dart';

class HelpView extends StatelessWidget {
  const HelpView({super.key});

  static const _faqs = [
    FaqItem(
      question: 'Bagaimana cara kerja kunci QRIS & transfer?',
      answer:
          'Saat pengeluaran mencapai batas jatah, Ngirit otomatis menahan akses pembayaran QRIS dan transfer di e-wallet sampai periode selesai.',
    ),
    FaqItem(
      question: 'Kenapa jatah aktif tidak bisa langsung diubah?',
      answer:
          'Supaya kamu tidak tergoda menaikkan batas di tengah periode. Jatah baru bisa diatur lagi setelah periode aktif berakhir.',
    ),
    FaqItem(
      question: 'Bagaimana cara mengajukan izin darurat?',
      answer:
          'Buka tab Nego, ambil foto langsung kondisi daruratmu, lalu tulis alasannya. Jika disetujui, akses pembayaran dibuka selama 15 menit.',
    ),
    FaqItem(
      question: 'Apakah foto bukti Nego disimpan di server?',
      answer:
          'Tidak. Evaluasi foto dilakukan langsung di perangkatmu untuk menjaga privasi.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: Get.back,
                    child: const SizedBox(
                      width: 36,
                      height: 44,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 20,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      'Bantuan & Dukungan',
                      style: AppTypography.titleLarge.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Pertanyaan Umum',
                style: AppTypography.titleMedium.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              const FaqListCard(items: _faqs),
              const SizedBox(height: AppSpacing.xl),
              Text(
                'Hubungi Kami',
                style: AppTypography.titleMedium.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              const ProfileMenuList(
                items: [
                  ProfileMenuItem(
                    title: 'Email Bantuan',
                    icon: IconsaxPlusLinear.sms,
                    trailingText: 'support@ngirit.app',
                  ),
                  ProfileMenuItem(
                    title: 'Laporkan Masalah',
                    icon: IconsaxPlusLinear.message_question,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

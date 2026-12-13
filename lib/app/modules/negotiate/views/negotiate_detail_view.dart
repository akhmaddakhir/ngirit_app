import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../models/negotiate_history.dart';
import '../../../theme/theme.dart';
import '../../../widgets/negotiate_detail_card.dart';

class NegotiateDetailView extends StatelessWidget {
  const NegotiateDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final item = Get.arguments as NegotiateHistory;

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
                      'Detail Nego',
                      style: AppTypography.titleLarge.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              NegotiateDetailCard(item: item),
            ],
          ),
        ),
      ),
    );
  }
}


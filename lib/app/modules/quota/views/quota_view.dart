import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../theme/theme.dart';
import '../controllers/quota_controller.dart';

class QuotaView extends GetView<QuotaController> {
  const QuotaView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: Text('Jatah', style: AppTypography.greeting),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../theme/theme.dart';
import '../../../widgets/top_bar.dart';
import '../controllers/quota_controller.dart';

class QuotaView extends GetView<QuotaController> {
  const QuotaView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: TopBar(title: 'Jatah'),
        ),
      ),
    );
  }
}

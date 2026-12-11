import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../theme/theme.dart';
import '../controllers/negotiate_controller.dart';

class NegotiateView extends GetView<NegotiateController> {
  const NegotiateView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: Text('Nego', style: AppTypography.greeting),
        ),
      ),
    );
  }
}

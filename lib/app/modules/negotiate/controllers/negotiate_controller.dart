import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NegotiateController extends GetxController {
  final reasonController = TextEditingController();

  @override
  void onClose() {
    reasonController.dispose();
    super.onClose();
  }
}

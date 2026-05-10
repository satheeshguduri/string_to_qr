import 'package:flutter/material.dart';
import 'package:get/get.dart';

class QrGeneratorController extends GetxController {
  final textController = TextEditingController();
  final qrData = ''.obs;

  bool get hasQrData => qrData.value.trim().isNotEmpty;

  void updateQrData(String value) {
    qrData.value = value;
  }

  void clearText() {
    textController.clear();
    qrData.value = '';
  }

  @override
  void onClose() {
    textController.dispose();
    super.onClose();
  }
}

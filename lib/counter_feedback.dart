import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Snackbar ucapan selamat, dipanggil tanpa BuildContext.
void showMilestoneSnackbar(int value) {
  Get.snackbar(
    'Selamat!',
    'Counter mencapai $value',
    snackPosition: SnackPosition.BOTTOM,
    duration: const Duration(seconds: 2),
  );
}

/// Dialog konfirmasi reset, dipanggil tanpa BuildContext.
/// [onConfirm] hanya dijalankan kalau user menekan "Ya".
void showResetDialog(VoidCallback onConfirm) {
  Get.defaultDialog(
    title: 'Konfirmasi',
    middleText: 'Yakin reset?',
    textConfirm: 'Ya',
    textCancel: 'Batal',
    onConfirm: () {
      onConfirm();
      Get.back(); // menutup dialog
    },
    onCancel: () {}, // tombol Batal otomatis menutup dialog
  );
}

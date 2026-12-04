import 'package:get/get.dart';

import 'counter_feedback.dart';

/// Controller versi Obx (reactive).
/// Nilai counter memakai .obs, jadi UI yang dibungkus Obx
/// berubah otomatis tanpa setState() dan tanpa update().
class CounterController extends GetxController {
  final count = 0.obs;

  void increment() {
    count.value++;
    if (count.value % 10 == 0) {
      showMilestoneSnackbar(count.value);
    }
  }

  void decrement() {
    // Angka tidak boleh minus.
    if (count.value > 0) {
      count.value--;
    }
  }

  void reset() {
    count.value = 0;
  }

  void confirmReset() {
    showResetDialog(reset);
  }
}

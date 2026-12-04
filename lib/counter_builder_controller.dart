import 'package:get/get.dart';

import 'counter_feedback.dart';

/// Controller versi GetBuilder (manual).
///
/// Perbedaan dengan versi Obx:
/// - Variabel biasa (int), BUKAN .obs, jadi tidak reaktif.
/// - UI baru ter-rebuild kalau update() dipanggil secara manual.
///   Lupa memanggil update() berarti angka berubah tetapi layar tidak.
/// - Lebih ringan karena tidak membuat stream/listener per variabel.
class CounterBuilderController extends GetxController {
  int count = 0;

  void increment() {
    count++;
    update(); // wajib dipanggil manual agar GetBuilder rebuild
    if (count % 10 == 0) {
      showMilestoneSnackbar(count);
    }
  }

  void decrement() {
    if (count > 0) {
      count--;
      update();
    }
  }

  void reset() {
    count = 0;
    update();
  }

  void confirmReset() {
    showResetDialog(reset);
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'counter_buttons.dart';
import 'counter_controller.dart';
import 'counter_display.dart';

/// Halaman counter versi Obx.
/// StatelessWidget: tidak ada setState() sama sekali.
class CounterObxPage extends StatelessWidget {
  CounterObxPage({super.key});

  final CounterController controller = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter (Obx)')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Obx otomatis rebuild saat controller.count berubah.
            Obx(() => CounterDisplay(value: controller.count.value)),
            const SizedBox(height: 32),
            CounterButtons(
              onAdd: controller.increment,
              onSubtract: controller.decrement,
              onReset: controller.confirmReset,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'counter_builder_controller.dart';
import 'counter_buttons.dart';
import 'counter_display.dart';

/// Halaman counter versi GetBuilder.
/// Tampilan sama dengan versi Obx, bedanya cara UI di-update:
/// GetBuilder hanya rebuild saat controller memanggil update().
class CounterBuilderPage extends StatelessWidget {
  CounterBuilderPage({super.key});

  final CounterBuilderController controller =
      Get.put(CounterBuilderController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter (GetBuilder)')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GetBuilder<CounterBuilderController>(
              builder: (c) => CounterDisplay(value: c.count),
            ),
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

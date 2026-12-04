import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'counter_builder_page.dart';
import 'counter_obx_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // GetMaterialApp wajib dipakai agar Get.snackbar, Get.defaultDialog,
    // dan Get.to() bisa dipanggil tanpa BuildContext.
    return GetMaterialApp(
      title: 'Counter GetX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter GetX')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.bolt),
              label: const Text('Versi Obx'),
              onPressed: () => Get.to(() => CounterObxPage()),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: const Icon(Icons.build),
              label: const Text('Versi GetBuilder'),
              onPressed: () => Get.to(() => CounterBuilderPage()),
            ),
          ],
        ),
      ),
    );
  }
}

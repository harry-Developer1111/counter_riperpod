import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../counter_provider/counter_provider.dart';
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {

      // Read state
    final count = ref.watch(counterProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riverpod Counter App'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              'Your Current Count',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              '$count',
              style: const TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),

            const SizedBox(height: 30),

            // Increment Button
            ElevatedButton.icon(
              onPressed: () {
                ref.read(counterProvider.notifier).increment();
              },
              icon: const Icon(Icons.add),
              label: const Text('Increment'),
            ),

            const SizedBox(height: 10),

            // Decrement Button
            ElevatedButton.icon(
              onPressed: () {
                ref.read(counterProvider.notifier).decrement();
              },
              icon: const Icon(Icons.remove),
              label: const Text('Decrement'),
            ),

            const SizedBox(height: 10),

            // Reset Button
            ElevatedButton.icon(
              onPressed: () {
                ref.read(counterProvider.notifier).reset();
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Reset'),
            ),
          ],
        ),
      ),
    );
  }
}

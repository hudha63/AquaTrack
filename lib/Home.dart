import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:second_app/water_provider.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final waterIntake = ref.watch(waterProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF5FAFF),
      appBar: AppBar(
        title: const Text('AquaTrack'),
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
      ),
      body:  Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Today\'s Water Intake', style: TextStyle(fontSize: 20)),

            const SizedBox(height: 15),

            Text(
              '$waterIntake ml',
              style: const TextStyle(
                fontSize: 35, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: () {
                ref.read(waterProvider.notifier).addWater();
              },

              child: const Text('+ 250 ml')
            ),
          ],
        ),
      ),
    );
  }
}

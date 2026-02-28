import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// Apne actual project structure ke hisab se import path check kar lein
import 'package:counter_app/features/controller/counter_controller.dart';

class CounterScreen extends ConsumerWidget {
  const CounterScreen({super.key});

  // Design Colors
  static const Color primaryBlue = Color(0xFF3A98D4);
  static const Color secondaryBlueBg = Color(0xFFE9F0F5);
  static const Color backgroundGrey = Color(0xFFF0F4F8);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. WATCH use karein taaki state change hote hi UI rebuild ho
    final counterState = ref.watch(counterControllerProvider);

    return SafeArea(
      child: Scaffold(
        backgroundColor: backgroundGrey,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 60),

            // --- Header Section ---
            const Text(
              'CounterFlow',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: primaryBlue,
                fontWeight: FontWeight.bold,
                fontSize: 34,
              ),
            ),
            const SizedBox(height: 12),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.0),
              child: Text(
                'Tranquil progress tracking, enhanced by intelligence.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.blueGrey,
                  fontSize: 15,
                  height: 1.5,
                ),
              ),
            ),

            // --- Center Card Section ---
            Expanded(
              child: Center(
                child: Container(
                  width: 320,
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(40),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 30,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Dynamic Counter Number
                      Text(
                        '${counterState.count}',
                        style: const TextStyle(
                          fontSize: 100,
                          fontWeight: FontWeight.w800,
                          color: primaryBlue,
                          height: 1.0,
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Control Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // Minus Button
                          _buildSmallButton(
                            icon: Icons.remove,
                            onTap: () => ref.read(counterControllerProvider.notifier).decrement(),
                          ),
                          // Plus Button (Big)
                          _buildBigButton(
                            icon: Icons.add,
                            onTap: () => ref.read(counterControllerProvider.notifier).increment(),
                          ),
                          // Reset Button
                          _buildSmallButton(
                            icon: Icons.refresh, // Standard reset icon
                            onTap: () => ref.read(counterControllerProvider.notifier).reset(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  // --- UI Helper Widgets ---

  Widget _buildSmallButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: secondaryBlueBg,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(50),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Icon(icon, color: primaryBlue, size: 24),
        ),
      ),
    );
  }

  Widget _buildBigButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: primaryBlue,
      elevation: 4,
      shadowColor: primaryBlue.withOpacity(0.4),
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(50),
        child: Padding(
          padding: const EdgeInsets.all(20.0), // Padding adjusted for design
          child: Icon(icon, color: Colors.white, size: 40),
        ),
      ),
    );
  }
}
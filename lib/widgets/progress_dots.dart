import 'package:flutter/material.dart';

class ProgressDots extends StatelessWidget {
  final int currentStep; // 0, 1, or 2

  const ProgressDots({
    super.key,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Dot 1
        Container(
          width: currentStep == 0 ? 18 : 4,
          height: 4,
          decoration: BoxDecoration(
            color: currentStep == 0
                ? const Color(0xFF29D6FF)
                : Colors.white24,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        const SizedBox(width: 5),
        // Dot 2
        Container(
          width: currentStep == 1 ? 18 : 4,
          height: 4,
          decoration: BoxDecoration(
            color: currentStep == 1
                ? const Color(0xFF29D6FF)
                : Colors.white24,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        const SizedBox(width: 5),
        // Dot 3
        Container(
          width: currentStep == 2 ? 18 : 4,
          height: 4,
          decoration: BoxDecoration(
            color: currentStep == 2
                ? const Color(0xFF29D6FF)
                : Colors.white24,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ],
    );
  }
}
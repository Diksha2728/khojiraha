import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/skip_button.dart';
import '../widgets/progress_dots.dart';

class Onboarding2Screen extends StatelessWidget {
  const Onboarding2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020B09),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Column(
            children: [
              // Reusable Skip Button
              SkipButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/signup');
                },
              ),

              // BEFORE/AFTER tags and Points row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // BEFORE - AFTER
                  const Row(
                    children: [
                      Text(
                        'BEFORE',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 16),
                      Text(
                        'AFTER',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  // Points and judgments
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Color(0xFFA8FF2F),
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        '+180 PTS',
                        style: TextStyle(
                          color: Color(0xFFA8FF2F),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 1,
                        height: 14,
                        color: Colors.white24,
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        '- awaiting 3 judgments',
                        style: TextStyle(
                          color: Colors.white38,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Content
              Expanded(
                child: Column(
                  children: [
                    Image.asset(
                      'assets/images/onbo2.png',
                      width: 250,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 40),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'STEP 02',
                        style: TextStyle(
                          color: Color(0xFF22D3FF),
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Hunt it down.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 38,
                          fontWeight: FontWeight.w900,
                          height: 1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Claim a report. Show up. Clean it. Post your before-and-after for the community to verify.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Bottom Navigation
              Row(
                children: [
                  const ProgressDots(currentStep: 1),
                  const Spacer(),
                  CustomButton(
                    text: 'NEXT',
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/onboarding3');
                    },
                    showArrow: true,
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
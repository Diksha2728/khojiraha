import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/skip_button.dart';
import '../widgets/progress_dots.dart';

class Onboarding1Screen extends StatelessWidget {
  const Onboarding1Screen({super.key});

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

              const Spacer(),

              // Content
              Column(
                children: [
                  Image.asset(
                    'assets/images/onbo1.png',
                    width: 250,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 70),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'STEP 01',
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
                      'Spot the dirt.',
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
                      'See a dirty back-alley, riverbank, or chowk? Snap it, drop a pin, and let the community know.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // Bottom Navigation
              Row(
                children: [
                  // Reusable Progress Dots (currentStep = 0 for first screen)
                  const ProgressDots(currentStep: 0),
                  const Spacer(),
                  // Reusable Custom Button
                  CustomButton(
                    text: 'NEXT',
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/onboarding2');
                    },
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

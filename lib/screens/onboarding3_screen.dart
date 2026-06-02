import 'package:flutter/material.dart';
import '../widgets/skip_button.dart';
import '../widgets/progress_dots.dart';
import '../widgets/custom_button.dart';

class Onboarding3Screen extends StatelessWidget {
  const Onboarding3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020402),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              // Reusable Skip Button
              SkipButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/signup');
                },
              ),

              const SizedBox(height: 10),

              // Illustration
              Expanded(
                child: Center(
                  child: Image.asset(
                    "assets/images/onbo3.png",
                    width: 280,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              // Bottom Content
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "STEP 03",
                    style: TextStyle(
                      color: Color(0xFFFFC928),
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Climb the ranks.",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 42,
                      fontWeight: FontWeight.w900,
                      height: 1,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    "Earn points, unlock badges, and flex Bronze to Mythic. Watch your ward turn green on the map.",
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    children: [
                      // Reusable Progress Dots
                      const ProgressDots(currentStep: 2),
                      const Spacer(),
                      // Reusable Custom Button
                      CustomButton(
                        text: 'GET STARTED',
                        onPressed: () {
                          Navigator.pushReplacementNamed(context, '/signup');
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
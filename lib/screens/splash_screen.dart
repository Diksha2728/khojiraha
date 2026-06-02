import 'dart:async';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacementNamed(context, '/onboarding1');
    });
  }

  Widget dot({bool active = false}) {
    return Container(
      width: 6,
      height: 6,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active
            ? const Color(0xFF8DFF1A)
            : const Color(0xFF5E8F18),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030806),
      body: Stack(
        children: [

          /// Green Glow
          Center(
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF8DFF1A).withOpacity(0.35),
                    blurRadius: 150,
                    spreadRadius: 50,
                  ),
                ],
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [

                const Spacer(),

                /// Logo Box - Using your spa.png image
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: const Color(0xFF8DFF1A),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF8DFF1A).withOpacity(0.7),
                        blurRadius: 40,
                        spreadRadius: 4,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.asset(
                      'assets/images/spa.png',  // Your image here
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                /// App Name
                RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: 'khojiraha',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -1,
                        ),
                      ),
                      TextSpan(
                        text: '.',
                        style: TextStyle(
                          color: Color(0xFF8DFF1A),
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  'खोजिरहन्छ - still on the hunt',
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 9,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const Spacer(),

                /// Bottom Dots
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    dot(),
                    const SizedBox(width: 4),
                    dot(active: true),
                    const SizedBox(width: 4),
                    dot(),
                  ],
                ),

                const SizedBox(height: 10),

                const Text(
                  'v0.1.0  •  KATHMANDU',
                  style: TextStyle(
                    color: Colors.white30,
                    fontSize: 8,
                    letterSpacing: 2,
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
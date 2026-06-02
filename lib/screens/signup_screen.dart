import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/form_field.dart';
import '../widgets/form_label.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController handleController =
      TextEditingController(text: "@ayush.kc");

  final TextEditingController emailController =
      TextEditingController(text: "ayush@gmail.com");

  final TextEditingController passwordController =
      TextEditingController(text: "**********");

  final TextEditingController wardController =
      TextEditingController(text: "Patan, Lalitpur");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020402),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 15),

              // Logo
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    "Khojiraha",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(width: 4),
                  CircleAvatar(
                    radius: 3,
                    backgroundColor: Color(0xFFA8FF2F),
                  )
                ],
              ),

              const SizedBox(height: 28),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "✦ JOIN THE HUNT",
                        style: TextStyle(
                          color: Color(0xFFA8FF2F),
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        "Create\nyour account.",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 42,
                          fontWeight: FontWeight.w900,
                          height: 0.95,
                        ),
                      ),

                      const SizedBox(height: 30),

                      // HANDLE field
                      const FormLabel(text: "HANDLE"),
                      CustomFormField(
                        controller: handleController,
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        "This is what shows in the feed",
                        style: TextStyle(
                          color: Colors.white38,
                          fontSize: 10,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // EMAIL field
                      const FormLabel(text: "EMAIL"),
                      CustomFormField(
                        controller: emailController,
                      ),

                      const SizedBox(height: 20),

                      // PASSWORD field
                      const FormLabel(text: "PASSWORD"),
                      CustomFormField(
                        controller: passwordController,
                        obscure: true,
                      ),

                      const SizedBox(height: 20),

                      // HOME WARD field
                      const FormLabel(text: "HOME WARD"),
                      CustomFormField(
                        controller: wardController,
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        "So we can share local reports",
                        style: TextStyle(
                          color: Colors.white38,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // CREATE ACCOUNT Button
              SizedBox(
                width: double.infinity,
                child: CustomButton(
                  text: "CREATE ACCOUNT",
                  onPressed: () {
                    // Add your signup logic here
                    // Then navigate to login or home
                    Navigator.pushReplacementNamed(context, '/login');
                  },
                ),
              ),

              const SizedBox(height: 14),

              // Login link - Fixed to navigate to Login Screen
              GestureDetector(
                onTap: () {
                  Navigator.pushReplacementNamed(context, '/login');
                },
                child: RichText(
                  text: const TextSpan(
                    text: "Already have an account? ",
                    style: TextStyle(
                      color: Colors.white38,
                      fontSize: 11,
                    ),
                    children: [
                      TextSpan(
                        text: "Log in",
                        style: TextStyle(
                          color: Color(0xFFA8FF2F),
                          fontWeight: FontWeight.w700,
                        ),
                      )
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
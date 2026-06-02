import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/form_field.dart';
import '../widgets/form_label.dart';
import '../widgets/back_arrow.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController =
      TextEditingController(text: "aayush@gmail.com");

  final TextEditingController passwordController =
      TextEditingController(text: "••••••••••");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // Back Arrow - Goes to Signup
              BackArrow(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/signup');
                },
              ),

              const SizedBox(height: 20),

              // Logo
              Center(
                child: RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: "khojiraha",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      TextSpan(
                        text: ".",
                        style: TextStyle(
                          color: Color(0xFFA3FF3F),
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 60),

              // Welcome badge
              const Text(
                "+ WELCOME BACK",
                style: TextStyle(
                  color: Color(0xFF42CFFF),
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                ),
              ),

              const SizedBox(height: 14),

              const Text(
                "Log in to\nyour hunt.",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 46,
                  height: 0.95,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 45),

              // Email field
              const FormLabel(text: "EMAIL OR HANDLE"),
              CustomFormField(
                controller: emailController,
                hintText: "aayush@gmail.com",
              ),

              const SizedBox(height: 24),

              // Password field
              const FormLabel(text: "PASSWORD"),
              CustomFormField(
                controller: passwordController,
                hintText: "••••••••••",
                obscure: true,
              ),

              const SizedBox(height: 10),

              // Forgot password
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    // Navigate to forgot password screen
                  },
                  child: const Text(
                    "Forgot password?",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),

              const Spacer(),

              // LOG IN button
              CustomButton(
                text: "LOG IN",
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/home');
                },
                width: double.infinity,
                height: 58,
                borderRadius: 40,
                backgroundColor: const Color(0xFFA3FF3F),
                fontSize: 18,
              ),

              const SizedBox(height: 18),

              // Create account link
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushReplacementNamed(context, '/signup');
                  },
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "New here? ",
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 14,
                          ),
                        ),
                        const TextSpan(
                          text: "Create account.",
                          style: TextStyle(
                            color: Color(0xFFA3FF3F),
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
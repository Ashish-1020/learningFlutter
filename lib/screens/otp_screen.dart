import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'auth_screen.dart';

class OtpScreen extends StatelessWidget {
  final String email;
  final VoidCallback onChangeEmail;

  const OtpScreen({
    super.key,
    required this.email,
    required this.onChangeEmail,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF93BCE1),
              Color(0xFF3F3FD5),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.95),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CollegeHeader(),
                      const SizedBox(height: 24),

                      // 📧 Email info + change option
                      _EmailInfo(
                        email: email,
                        onChangeEmail: onChangeEmail,
                      ),

                      const SizedBox(height: 24),
                      const OtpInputSection(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _EmailInfo extends StatelessWidget {
  final String email;
  final VoidCallback onChangeEmail;

  const _EmailInfo({
    required this.email,
    required this.onChangeEmail,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "OTP sent to",
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 4),
        Text(
          email,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: onChangeEmail,
          child: const Text("Wrong email? Change"),
        ),
      ],
    );
  }
}


class OtpInputSection extends StatelessWidget {
  const OtpInputSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          keyboardType: TextInputType.number,
          maxLength: 6,
          decoration: InputDecoration(
            labelText: "Enter 6-digit OTP",
            prefixIcon: const Icon(Icons.lock_outline),
            counterText: "",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            onPressed: () {
              // Verify OTP API
            },
            child: const Text(
              "Verify & Login",
              style: TextStyle(fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }
}


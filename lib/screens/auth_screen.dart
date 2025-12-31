import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:learningproject/screens/otp_screen.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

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
                    children: const [
                      CollegeHeader(),
                      SizedBox(height: 32),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0),
                        child: EmailInputSection(),
                      ),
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

class EmailInputSection extends StatefulWidget {
  const EmailInputSection({super.key});

  @override
  State<EmailInputSection> createState() => _EmailInputSectionState();
}

class _EmailInputSectionState extends State<EmailInputSection> {
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _emailController,
          decoration: InputDecoration(
            labelText: "Institute Email ID",
            hintText: "example@rgipt.ac.in",
            prefixIcon: const Icon(Icons.email_outlined),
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
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              backgroundColor: Colors.indigo,
            ),
            onPressed: () {
              final email = _emailController.text.trim();

              if (email.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Please enter email"),
                  ),
                );
                return;
              }

              sendOtp(email);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => OtpScreen(
                    email: email,
                    onChangeEmail: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              );
            },
            child: const Text(
              "Send OTP",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void sendOtp(String email) {
    print("OTP sent to $email");
  }
}



class CollegeHeader extends StatelessWidget {
  const CollegeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child:Image.asset(
            "assets/images/logo_clg.png",
            errorBuilder: (_, __, ___) => const Text("ASSET NOT FOUND"),
          ),
        ),

        const SizedBox(height: 40),


        Text(
          "Rajiv Gandhi Institute of Petroleum Technology",
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
        ),

        const SizedBox(height: 6),


        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.indigo.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            "Gate Pass Management System",
            style: TextStyle(
              color: Colors.indigo,
              fontWeight: FontWeight.w600,
              fontSize: 13,
              letterSpacing: 0.6,
            ),
          ),
        ),
      ],
    );
  }
}



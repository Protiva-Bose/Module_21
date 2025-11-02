import 'package:flutter/material.dart';
import 'package:module_t_oo/views/forgot_pass/verify_otp.dart';
import 'package:provider/provider.dart';
import '../../core/routes/route_names.dart';
import '../../view_models/login_screen_viewmodel.dart';
import '../../view_models/verification_viewmodel.dart';
import '../home/home_screen.dart';
import '../home/profile_details.dart';

class VerifyMail extends StatefulWidget {
  const VerifyMail({super.key});

  @override
  State<VerifyMail> createState() => _VerifyMailState();
}

class _VerifyMailState extends State<VerifyMail> {
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Center(
            child: SingleChildScrollView(
              child: Consumer<VerificationViewmodel>(
                builder: (context, verifyVM, _) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      "Enter your mail 👋",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Email Field
                    TextField(
                      controller: emailController,
                      decoration: InputDecoration(
                        labelText: "Email",
                        prefixIcon: const Icon(Icons.email_outlined),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 20),

                    // 🔹 Login Button
                    ElevatedButton(
                      onPressed: verifyVM.isLoading
                          ? null
                          : () async {
                        final success = await verifyVM.sendOtp(emailController.text.trim());

                        if (!mounted) return;

                        if (success) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Otp send Successful 🎉"),
                              backgroundColor: Colors.green,
                            ),
                          );

                          // Navigate to Home Page
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const VerifyOtp(),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                verifyVM.errorMessage ??
                                    "Otp send failed. Please try again.",
                              ),
                              backgroundColor: Colors.redAccent,
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: Colors.blueAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: verifyVM.isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                        "Send Otp",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

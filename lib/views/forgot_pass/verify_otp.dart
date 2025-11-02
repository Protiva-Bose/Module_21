import 'package:flutter/material.dart';
import 'package:module_t_oo/views/forgot_pass/change_password.dart';
import 'package:provider/provider.dart';
import '../../core/routes/route_names.dart';
import '../../view_models/login_screen_viewmodel.dart';
import '../../view_models/verification_viewmodel.dart';
import '../home/home_screen.dart';
import '../home/profile_details.dart';

class VerifyOtp extends StatefulWidget {
  const VerifyOtp({super.key});

  @override
  State<VerifyOtp> createState() => _VerifyOtpState();
}

class _VerifyOtpState extends State<VerifyOtp> {
  final TextEditingController otpController = TextEditingController();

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
                      "Enter your otp 👋",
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
                      controller: otpController,
                      decoration: InputDecoration(
                        labelText: "OTP",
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
                        final success = await verifyVM.verifyOtp(otpController.text.trim());

                        if (!mounted) return;

                        if (success) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Otp verification Successful 🎉"),
                              backgroundColor: Colors.green,
                            ),
                          );

                          // Navigate to Home Page
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ChangePassword(),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                verifyVM.errorMessage ??
                                    "Otp verification failed. Please try again.",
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
                        "Confirm",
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

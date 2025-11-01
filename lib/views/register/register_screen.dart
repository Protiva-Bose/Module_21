import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../view_models/register_screen_viewmodel.dart';
import '../login/login_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _mobile = TextEditingController();
  final _password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final registerVM = Provider.of<RegisterViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Register")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _email,
                  decoration: const InputDecoration(labelText: "Email"),
                  validator: (v) => v!.isEmpty ? "Enter email" : null,
                ),
                TextFormField(
                  controller: _firstName,
                  decoration: const InputDecoration(labelText: "First Name"),
                  validator: (v) => v!.isEmpty ? "Enter first name" : null,
                ),
                TextFormField(
                  controller: _lastName,
                  decoration: const InputDecoration(labelText: "Last Name"),
                  validator: (v) => v!.isEmpty ? "Enter last name" : null,
                ),
                TextFormField(
                  controller: _mobile,
                  decoration: const InputDecoration(labelText: "Mobile"),
                  validator: (v) => v!.isEmpty ? "Enter mobile" : null,
                ),
                TextFormField(
                  controller: _password,
                  decoration: const InputDecoration(labelText: "Password"),
                  obscureText: true,
                  validator: (v) => v!.isEmpty ? "Enter password" : null,
                ),
                const SizedBox(height: 20),
                registerVM.isLoading
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      bool success = await registerVM.register(
                        email: _email.text,
                        firstName: _firstName.text,
                        lastName: _lastName.text,
                        mobile: _mobile.text,
                        password: _password.text,
                      );

                      if (success) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text(
                                "Registration Successful!",
                                style: TextStyle(color: Colors.white),
                              ),
                              backgroundColor: Colors.green,
                              behavior: SnackBarBehavior.floating,
                              margin: const EdgeInsets.all(16),
                            ),
                          );

                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(),
                            ),
                          );
                        }
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                registerVM.errorMessage ?? "Failed"),
                          ),
                        );
                      }
                    }
                  },
                  child: const Text("Register"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

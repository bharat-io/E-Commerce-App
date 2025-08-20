import 'package:e_commerce/utill/app_routes.dart';
import 'package:e_commerce/widgets/authfield.dart';
import 'package:e_commerce/widgets/primary_button.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final name = TextEditingController();
  final email = TextEditingController();
  final pass = TextEditingController();
  final repass = TextEditingController();
  bool marketing = true;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              Text('Create Account',
                  style: const TextStyle(
                      fontSize: 26, fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text('Join us and get great deals',
                  style: TextStyle(color: Colors.black54)),
              const SizedBox(height: 24),
              AuthField(hint: 'Full Name', controller: name),
              const SizedBox(height: 14),
              AuthField(
                  hint: 'Email',
                  keyboard: TextInputType.emailAddress,
                  controller: email),
              const SizedBox(height: 14),
              AuthField(hint: 'Password', controller: pass, isPassword: true),
              const SizedBox(height: 14),
              AuthField(
                  hint: 'Confirm Password',
                  controller: repass,
                  isPassword: true),
              const SizedBox(height: 10),
              Row(
                children: [
                  Checkbox(
                    value: marketing,
                    activeColor: cs.primary,
                    onChanged: (v) => setState(() => marketing = v ?? true),
                  ),
                  const Expanded(child: Text('Send me promotions and updates')),
                ],
              ),
              const SizedBox(height: 8),
              PrimaryButton(
                label: 'Create Account',
                onPressed: () {
                  // TODO: validation + API
                  if (pass.text != repass.text) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Passwords do not match')),
                    );
                    return;
                  }
                  Navigator.pushReplacementNamed(context, AppRoutes.home);
                },
              ),
              const SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Already have an account? '),
                  GestureDetector(
                    onTap: () => Navigator.pushReplacementNamed(
                        context, AppRoutes.login),
                    child: Text('Login',
                        style: TextStyle(
                            color: cs.primary, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_textfield.dart';
import '../../../app/routes.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Account')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Join IT SYSTEM SERVICE',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Create an account to shop and book services',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 32),
              const CustomTextField(
                label: 'Full Name',
                prefixIcon: Icon(Icons.person_outline),
              ),
              const SizedBox(height: 16),
              const CustomTextField(
                label: 'Email',
                prefixIcon: Icon(Icons.email_outlined),
              ),
              const SizedBox(height: 16),
              const CustomTextField(
                label: 'Phone Number',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
              const SizedBox(height: 16),
              const CustomTextField(
                label: 'Password',
                isPassword: true,
                prefixIcon: Icon(Icons.lock_outline),
              ),
              const SizedBox(height: 16),
              const CustomTextField(
                label: 'Confirm Password',
                isPassword: true,
                prefixIcon: Icon(Icons.lock_clock_outlined),
              ),
              const SizedBox(height: 32),
              CustomButton(
                text: 'SIGN UP',
                onPressed: () {
                  Navigator.pushReplacementNamed(context, AppRouter.home);
                },
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already have an account?"),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Login'),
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

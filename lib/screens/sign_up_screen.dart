import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../core/app_colors.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lavender,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 80),
            // Header
            Center(
              child: Column(
                children: [
                  Text(
                    'LEEZZA',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      fontStyle: FontStyle.italic,
                      fontSize: 48,
                      letterSpacing: -2,
                    ),
                  ),
                  Text(
                    'JOIN THE ATELIER',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      letterSpacing: 2,
                      color: AppColors.black.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),

            // Sign Up Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.black, width: 1.5),
                  boxShadow: const [
                    BoxShadow(color: AppColors.black, offset: Offset(8, 8)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CREATE ACCOUNT',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    Text(
                      'Become a member of the digital fashion elite.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Full Name
                    _buildLabel('FULL NAME'),
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'ANNA WINTOUR',
                        suffixIcon: const Icon(
                          Symbols.person,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Email
                    _buildLabel('EMAIL ADDRESS'),
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'vogue@leezza.com',
                        suffixIcon: const Icon(
                          Symbols.alternate_email,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Password
                    _buildLabel('PASSWORD'),
                    TextField(
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: '••••••••',
                        suffixIcon: const Icon(
                          Symbols.visibility_off,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Sign Up Button
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(context, '/home');
                        },
                        child: const Text('SIGN UP'),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Login Link
                    Center(
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: RichText(
                          text: TextSpan(
                            text: "Already have an account? ",
                            style: Theme.of(context).textTheme.bodyMedium,
                            children: const [
                              TextSpan(
                                text: 'LOGIN',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../core/app_actions.dart';
import '../core/app_colors.dart';
import '../core/auth_service.dart';
import '../widgets/app_logo.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _rememberMe = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lavender,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 80),
            Center(
              child: Column(
                children: [
                  const AppLogo.full(height: 132, borderRadius: 18),
                  const SizedBox(height: 14),
                  Text(
                    'DIGITAL FASHION ATELIER',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      letterSpacing: 2,
                      color: AppColors.black.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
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
                child: AutofillGroup(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'WELCOME BACK',
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                      Text(
                        'Sign in to your editorial wardrobe.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 32),
                      _buildLabel('EMAIL ADDRESS'),
                      TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.email],
                        decoration: const InputDecoration(
                          hintText: 'naseeba@leezza.com',
                          suffixIcon: Icon(
                            Symbols.alternate_email,
                            color: AppColors.black,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildLabel('PASSWORD'),
                          TextButton(
                            onPressed: _isLoading ? null : _resetPassword,
                            child: const Text(
                              'Forgot Password?',
                              style: TextStyle(
                                decoration: TextDecoration.underline,
                                color: AppColors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                      TextField(
                        controller: _passwordController,
                        obscureText: true,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.password],
                        onSubmitted: (_) => _signIn(),
                        decoration: const InputDecoration(
                          hintText: '********',
                          suffixIcon: Icon(
                            Symbols.visibility_off,
                            color: AppColors.black,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Checkbox(
                            value: _rememberMe,
                            onChanged: _isLoading
                                ? null
                                : (value) {
                                    setState(() {
                                      _rememberMe = value ?? true;
                                    });
                                  },
                            side: const BorderSide(
                              color: AppColors.black,
                              width: 2,
                            ),
                          ),
                          const Text(
                            'REMEMBER ME',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 60,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _signIn,
                          child: _isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.white,
                                  ),
                                )
                              : const Text('LOGIN'),
                        ),
                      ),
                      const SizedBox(height: 32),
                      Row(
                        children: [
                          const Expanded(
                            child: Divider(
                              color: Colors.black12,
                              thickness: 1.5,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                            ),
                            child: Text(
                              'OR CONTINUE WITH',
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(color: Colors.black45),
                            ),
                          ),
                          const Expanded(
                            child: Divider(
                              color: Colors.black12,
                              thickness: 1.5,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: _buildSocialBtn(
                              'GOOGLE',
                              'https://lh3.googleusercontent.com/aida-public/AB6AXuC9kWpSXxHdeOYpP5N9xpatVtfA42jbo4VN0lVHABkP_kgvtXNRV6bZRqIn3Lacq46dQD54aD-4FQbi8ZG3NsvPUfJ4u4cp4bI4BF5bT_nkeiN7pX32qXFslMlJCOX-f23fqrgqlBL365ra4IohcXPscusIbUFpx_lLP0zwfVXoqjwftxymyTZjqbYz5RDyFfK0U4qAjLDFuwhTmlfLKnVJNeT5BPpGW1W4wQoVNU0Y8SUKx2qd3vZMmoELV_RLX8CNTAxohtsERkc',
                              onTap: () => showAppSnackBar(
                                context,
                                'Enable Google provider in Firebase Console before using this sign-in.',
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildSocialBtn(
                              'APPLE',
                              null,
                              icon: Symbols.ios_share,
                              onTap: () => showAppSnackBar(
                                context,
                                'Enable Apple provider in Firebase Console before using this sign-in.',
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      Center(
                        child: GestureDetector(
                          onTap: _isLoading
                              ? null
                              : () => Navigator.pushNamed(context, '/signup'),
                          child: RichText(
                            text: TextSpan(
                              text: "Don't have an account? ",
                              style: Theme.of(context).textTheme.bodyMedium,
                              children: const [
                                TextSpan(
                                  text: 'SIGN UP NOW',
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
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Future<void> _signIn() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      showAppSnackBar(context, 'Enter your email and password.');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await AuthService.instance.signIn(
        email: email,
        password: password,
        rememberMe: _rememberMe,
      );
      if (!mounted) {
        return;
      }
      Navigator.pushReplacementNamed(context, '/home');
    } catch (error) {
      if (!mounted) {
        return;
      }
      showAppSnackBar(context, AuthService.instance.errorMessage(error));
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _resetPassword() async {
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      showAppSnackBar(context, 'Enter your email address first.');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await AuthService.instance.resetPassword(email);
      if (!mounted) {
        return;
      }
      showAppSnackBar(context, 'Password reset email sent.');
    } catch (error) {
      if (!mounted) {
        return;
      }
      showAppSnackBar(context, AuthService.instance.errorMessage(error));
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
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

  Widget _buildSocialBtn(
    String label,
    String? imageUrl, {
    IconData? icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.black, width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (imageUrl != null)
              Image.network(imageUrl, width: 20, height: 20)
            else if (icon != null)
              Icon(icon, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../core/app_colors.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
                    'DIGITAL FASHION ATELIER',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      letterSpacing: 2,
                      color: AppColors.black.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
            
            // Login Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.black, width: 1.5),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.black,
                      offset: Offset(8, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('WELCOME BACK', style: Theme.of(context).textTheme.headlineLarge),
                    Text(
                      'Sign in to your editorial wardrobe.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.onSurfaceVariant),
                    ),
                    const SizedBox(height: 32),
                    
                    // Email
                    _buildLabel('EMAIL ADDRESS'),
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'vogue@leezza.com',
                        suffixIcon: const Icon(Symbols.alternate_email, color: AppColors.black),
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // Password
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildLabel('PASSWORD'),
                        TextButton(
                          onPressed: () {},
                          child: const Text('Forgot Password?', style: TextStyle(decoration: TextDecoration.underline, color: AppColors.black)),
                        ),
                      ],
                    ),
                    TextField(
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: '••••••••',
                        suffixIcon: const Icon(Symbols.visibility_off, color: AppColors.black),
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Remember Me
                    Row(
                      children: [
                        Checkbox(
                          value: false,
                          onChanged: (v) {},
                          side: const BorderSide(color: AppColors.black, width: 2),
                        ),
                        const Text('REMEMBER ME', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 32),
                    
                    // Login Button
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(context, '/home');
                        },
                        child: const Text('LOGIN'),
                      ),
                    ),
                    const SizedBox(height: 32),
                    
                    // Divider
                    Row(
                      children: [
                        const Expanded(child: Divider(color: Colors.black12, thickness: 1.5)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Text('OR CONTINUE WITH', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.black45)),
                        ),
                        const Expanded(child: Divider(color: Colors.black12, thickness: 1.5)),
                      ],
                    ),
                    const SizedBox(height: 24),
                    
                    // Social Login
                    Row(
                      children: [
                        Expanded(child: _buildSocialBtn('GOOGLE', 'https://lh3.googleusercontent.com/aida-public/AB6AXuC9kWpSXxHdeOYpP5N9xpatVtfA42jbo4VN0lVHABkP_kgvtXNRV6bZRqIn3Lacq46dQD54aD-4FQbi8ZG3NsvPUfJ4u4cp4bI4BF5bT_nkeiN7pX32qXFslMlJCOX-f23fqrgqlBL365ra4IohcXPscusIbUFpx_lLP0zwfVXoqjwftxymyTZjqbYz5RDyFfK0U4qAjLDFuwhTmlfLKnVJNeT5BPpGW1W4wQoVNU0Y8SUKx2qd3vZMmoELV_RLX8CNTAxohtsERkc')),
                        const SizedBox(width: 12),
                        Expanded(child: _buildSocialBtn('APPLE', null, icon: Symbols.ios_share)),
                      ],
                    ),
                    const SizedBox(height: 32),
                    
                    // Sign Up Link
                    Center(
                      child: GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/signup'),
                        child: RichText(
                          text: TextSpan(
                            text: "Don't have an account? ",
                            style: Theme.of(context).textTheme.bodyMedium,
                            children: const [
                              TextSpan(
                                text: 'SIGN UP NOW',
                                style: TextStyle(fontWeight: FontWeight.w700, decoration: TextDecoration.underline),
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
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
    );
  }

  Widget _buildSocialBtn(String label, String? imageUrl, {IconData? icon}) {
    return Container(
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
          Text(label, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
        ],
      ),
    );
  }
}

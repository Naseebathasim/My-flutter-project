import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../core/app_colors.dart';
import '../widgets/app_logo.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lavender,
      body: Stack(
        children: [
          // Background accents
          Positioned(
            top: 40,
            right: -80,
            child: Transform.rotate(
              angle: 0.2,
              child: Opacity(
                opacity: 0.1,
                child: Container(
                  width: 250,
                  height: 400,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.black, width: 1.5),
                    image: const DecorationImage(
                      image: NetworkImage(
                        'https://lh3.googleusercontent.com/aida-public/AB6AXuDiT1PMVJWS513y7oOKkIQKYGL2iuyLnBmcz7oT-vy_QAhP5CnhvxGzxefHHFKpPZO3D67dxh4PU0fiNLt9ZdOoYJuHiBbCSaDI1fBXJnhtY0nnf41zVvwA-t-n0JjRPuV8GELfvTFUEDsLXyRXTw3eKXOF291v-rKS8zDVLsX0i3cnGYfksTdVIQBHRpZnDgll9yhkTfn1hF41yZc13rPAjjhdM1Oem5flfEEMtgxGHUrkUYQPravEx91XoeBNWeMJGXYZ2use1oY',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
          ),

          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Hero Image with editorial shadow
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 200,
                        height: 280,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          border: Border.all(
                            color: AppColors.black,
                            width: 1.5,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: AppColors.black,
                              offset: Offset(12, 12),
                            ),
                          ],
                        ),
                        child: Image.network(
                          'https://lh3.googleusercontent.com/aida-public/AB6AXuBcnx5a4evKsdt9FVUrpEy46oISVudifsvT76sjpoBW8FDd3RLOPeUCXFB-VII3YTqR5Rin8QWYyn1vtVterJivsG0auItAN3Rurs598rl9TlNxlBGPDWeYoonmcEcwZl0pfV-y0Z3NV5-xk6Krfua0a2g2OvbJIHmxdSWZMXxCxzDu3gTfgVygbJoJJELX7FYFSoSDWrJTp9u-oTy71TtfOxdSo4VL5i7CUsHuDZAtdY4I0bJlbMZosXVb3l4RWuJoDqr9K3aycKI',
                          fit: BoxFit.cover,
                        ),
                      ),
                      const Positioned(
                        bottom: -16,
                        right: -16,
                        child: CircleAvatar(
                          radius: 24,
                          backgroundColor: AppColors.black,
                          child: Icon(
                            Symbols.auto_awesome,
                            color: AppColors.lavender,
                            size: 24,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 48),

                  // Logo
                  const AppLogo.full(height: 150, borderRadius: 18),
                  const SizedBox(height: 16),
                  Text(
                    'COUTURE FOR THE DIGITAL AGE',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      letterSpacing: 2,
                      color: AppColors.black.withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(height: 48),

                  // Enter Button
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, '/auth');
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text('ENTER STUDIO'),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Progress dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildDot(true),
                      _buildDot(false),
                      _buildDot(false),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'EST. 2024',
                style: TextStyle(
                  letterSpacing: 4,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: Colors.black45,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDot(bool isActive) {
    return Container(
      width: 8,
      height: 8,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive
            ? AppColors.black
            : AppColors.black.withValues(alpha: 0.2),
      ),
    );
  }
}

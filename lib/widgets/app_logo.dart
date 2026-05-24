import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class AppLogo extends StatelessWidget {
  final double height;
  final bool markOnly;
  final double borderRadius;

  const AppLogo.full({super.key, this.height = 144, this.borderRadius = 16})
    : markOnly = false;

  const AppLogo.mark({super.key, this.height = 36, this.borderRadius = 10})
    : markOnly = true;

  static const String fullAsset = 'assets/images/leezza_logo.png';
  static const String markAsset = 'assets/images/leezza_mark.png';

  @override
  Widget build(BuildContext context) {
    final asset = markOnly ? markAsset : fullAsset;

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.asset(asset, height: height, fit: BoxFit.contain),
    );
  }
}

class AppBarLogo extends StatelessWidget {
  const AppBarLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AppLogo.mark(height: 30, borderRadius: 8),
        const SizedBox(width: 8),
        Text(
          'LEEZZA',
          style:
              Theme.of(context).appBarTheme.titleTextStyle ??
              const TextStyle(
                color: AppColors.black,
                fontWeight: FontWeight.w900,
                fontSize: 22,
              ),
        ),
      ],
    );
  }
}

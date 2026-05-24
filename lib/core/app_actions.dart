import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import 'app_colors.dart';

void showAppSnackBar(BuildContext context, String message) {
  final messenger = ScaffoldMessenger.of(context);
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: AppColors.white)),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.black,
      ),
    );
}

void goToMainTab(BuildContext context, int index) {
  Navigator.of(
    context,
  ).pushNamedAndRemoveUntil('/home', (route) => false, arguments: index);
}

void showAppMenu(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.lavender,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
    ),
    builder: (sheetContext) {
      Widget menuItem(String title, IconData icon, VoidCallback onTap) {
        return ListTile(
          leading: Icon(icon, color: AppColors.black),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          trailing: const Icon(Symbols.chevron_right, color: AppColors.black),
          onTap: () {
            Navigator.pop(sheetContext);
            onTap();
          },
        );
      }

      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44,
                height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: AppColors.black,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
              menuItem('Home', Symbols.home, () => goToMainTab(context, 0)),
              menuItem(
                'Shop',
                Symbols.storefront,
                () => goToMainTab(context, 1),
              ),
              menuItem(
                'Favorites',
                Symbols.favorite,
                () => goToMainTab(context, 2),
              ),
              menuItem(
                'Bag',
                Symbols.shopping_bag,
                () => goToMainTab(context, 3),
              ),
              menuItem(
                'Profile',
                Symbols.person,
                () => goToMainTab(context, 4),
              ),
              const Divider(color: AppColors.black),
              menuItem(
                'Orders',
                Symbols.inventory_2,
                () => Navigator.pushNamed(context, '/orders'),
              ),
              menuItem(
                'Notifications',
                Symbols.notifications,
                () => Navigator.pushNamed(context, '/notifications'),
              ),
            ],
          ),
        ),
      );
    },
  );
}

void showSizeGuide(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
    ),
    builder: (context) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'SIZE GUIDE',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 16),
              _sizeRow('XS', 'Chest 32-34 in', 'Waist 24-26 in'),
              _sizeRow('S', 'Chest 35-37 in', 'Waist 27-29 in'),
              _sizeRow('M', 'Chest 38-40 in', 'Waist 30-32 in'),
              _sizeRow('L', 'Chest 41-43 in', 'Waist 33-35 in'),
              _sizeRow('XL', 'Chest 44-46 in', 'Waist 36-38 in'),
            ],
          ),
        ),
      );
    },
  );
}

Widget _sizeRow(String size, String chest, String waist) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 10),
    decoration: const BoxDecoration(
      border: Border(bottom: BorderSide(color: Colors.black12)),
    ),
    child: Row(
      children: [
        SizedBox(
          width: 42,
          child: Text(
            size,
            style: const TextStyle(fontWeight: FontWeight.w900),
          ),
        ),
        Expanded(child: Text(chest)),
        Expanded(child: Text(waist)),
      ],
    ),
  );
}

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../core/app_actions.dart';
import '../core/app_colors.dart';
import '../widgets/app_logo.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lavender,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Symbols.arrow_back, color: AppColors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const AppBarLogo(),
        actions: [
          IconButton(
            icon: const Icon(Symbols.search, color: AppColors.black),
            onPressed: () => Navigator.pushNamed(context, '/search'),
          ),
          IconButton(
            icon: const Icon(Symbols.shopping_bag, color: AppColors.black),
            onPressed: () => goToMainTab(context, 3),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: AppColors.black, height: 1.5),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            const Text(
              'NOTIFICATIONS',
              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 32),
            ),
            const Text(
              'Stay updated with your latest drops and orders.',
              style: TextStyle(color: Colors.black54, fontSize: 14),
            ),
            const SizedBox(height: 32),

            const Text(
              'TODAY',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 12,
                color: Colors.black26,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 16),
            _buildNotificationItem(
              context,
              'New Drop: Summer Collection',
              '2h ago',
              "Our highly anticipated 'Solstice' collection is now live. Explore breezy linens and vibrant prints.",
              Symbols.new_releases,
              imageUrl:
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuBERVGHzOqLj4vUS-FrwKaCQX9XOFrlVucUdbaSt0PKIqcQtLpHPsSDSutWRcKC4gttzkr-HWLrYt4rdN7pQtMGn08HV-kAVg1oql6EePkjKR0F0VjGcKgoQMM2eS9ZWR4iARa_jcMTAZMq_PbG6qIaLZOztgQaxpQt0qvz5KpaNRkeOMczVA0cWOIIpatMbbdf8EuU8z_P_z9MpQYcyk7k4PvcGMvCwjeEAYY5VfzI7bPty8W81X4iciYYlJWicK5fxrwlXvXzW7I',
            ),
            const SizedBox(height: 16),
            _buildNotificationItem(
              context,
              'Flash Sale 20% Off',
              '5h ago',
              'Everything in your favorites is now on sale for the next 4 hours. Use code: FLASH20',
              Symbols.bolt,
              isBlack: true,
            ),
            const SizedBox(height: 32),
            const Text(
              'YESTERDAY',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 12,
                color: Colors.black26,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 16),
            _buildNotificationItem(
              context,
              'Order Shipped',
              '1d ago',
              'Your order #LZ-88291 has been picked up and is on its way to you.',
              Symbols.local_shipping,
              hasAction: true,
            ),
            const SizedBox(height: 16),
            _buildNotificationItem(
              context,
              'Back In Stock!',
              '1d ago',
              "The 'Midnight' Cargo Pants you loved are finally back. Grab them before they vanish again.",
              Symbols.inventory_2,
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationItem(
    BuildContext context,
    String title,
    String time,
    String body,
    IconData icon, {
    String? imageUrl,
    bool isBlack = false,
    bool hasAction = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isBlack ? AppColors.black : AppColors.white,
        border: Border.all(color: AppColors.black, width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isBlack ? AppColors.white : AppColors.lavender,
              border: Border.all(color: AppColors.black, width: 1.5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: AppColors.black, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                          color: isBlack ? Colors.white : AppColors.black,
                        ),
                      ),
                    ),
                    Text(
                      time,
                      style: TextStyle(
                        fontSize: 10,
                        color: isBlack ? Colors.white54 : Colors.black26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: TextStyle(
                    fontSize: 12,
                    color: isBlack ? Colors.white70 : Colors.black54,
                  ),
                ),
                if (imageUrl != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    height: 120,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.black, width: 1.5),
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: NetworkImage(imageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
                if (hasAction) ...[
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: () => Navigator.pushNamed(context, '/orders'),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.black, width: 1.5),
                        borderRadius: BorderRadius.circular(20),
                        color: AppColors.lavender.withValues(alpha: 0.3),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Symbols.package_2,
                            size: 14,
                            color: AppColors.black,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Track Package',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

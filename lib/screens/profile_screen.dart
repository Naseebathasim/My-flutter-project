import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../core/app_actions.dart';
import '../core/app_colors.dart';
import '../core/auth_service.dart';
import '../widgets/app_logo.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = AuthService.instance.currentUser;
    final displayName = user?.displayName?.trim();
    final profileName = displayName == null || displayName.isEmpty
        ? 'LEEZZA Member'
        : displayName;
    final profileEmail = user?.email ?? 'guest@leezza.com';
    final memberStatus = user == null
        ? 'Guest'
        : user.emailVerified
        ? 'Verified Member'
        : 'Email Not Verified';

    return Scaffold(
      backgroundColor: AppColors.lavender,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Symbols.menu, color: AppColors.black),
          onPressed: () => showAppMenu(context),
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
          children: [
            const SizedBox(height: 24),
            // Profile Header
            Center(
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.black,
                            width: 1.5,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: AppColors.black,
                              offset: Offset(4, 4),
                            ),
                          ],
                          image: const DecorationImage(
                            image: NetworkImage(
                              'https://lh3.googleusercontent.com/aida-public/AB6AXuCJd6uiXLVe8AYIfdjFEZfWwqKEC2kItFHWxcFTdn3FTWXZ9Nm1NliYB0-o4hatFp-gbQIj-D92cq0CjFh4Oab48EI590KGQztSFUnpCQfkYz9_XF9VyEgRPHjYakVJfy_8LJlhxnG_S3qkjS0VE_tvOcCRturwF7OrhlqUBWiUXr0-Zg_KJBgHWPSx1V1h8BqVd3lrSYfQCF7pFuQvVdNPIetf0tqAl8rjKGMvF4Ly_2XNtgpYOLnypyitVfAKlR9LsMm8YAf5WzI',
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: () => showAppSnackBar(
                            context,
                            'Profile photo editing is ready for account setup.',
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.black,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.white,
                                width: 1.5,
                              ),
                            ),
                            child: const Icon(
                              Symbols.edit,
                              color: AppColors.white,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    profileName,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  Text(
                    '$profileEmail - $memberStatus',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.black54),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Quick Stats
            Row(
              children: [
                Expanded(
                  child: _buildStatCard('ORDERS', '12', Symbols.shopping_bag),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard('SAVED', '48', Symbols.favorite),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Menu Items
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                border: Border.all(color: AppColors.black, width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _buildMenuItem(context, 'Edit Profile', Symbols.person_edit),
                  _buildDivider(),
                  _buildMenuItem(
                    context,
                    'Orders',
                    Symbols.inventory_2,
                    route: '/orders',
                  ),
                  _buildDivider(),
                  _buildMenuItem(context, 'Favorites', Symbols.favorite_border),
                  _buildDivider(),
                  _buildMenuItem(
                    context,
                    'Payment Methods',
                    Symbols.credit_card,
                    route: '/payment',
                  ),
                  _buildDivider(),
                  _buildMenuItem(context, 'Settings', Symbols.settings),
                  _buildDivider(),
                  _buildMenuItem(
                    context,
                    'Help Center',
                    Symbols.help_center,
                    isLast: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Logout Button
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () => _signOut(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.black,
                  foregroundColor: AppColors.white,
                ),
                child: const Text('LOG OUT'),
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.black, width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.lavender,
              border: Border.all(color: AppColors.black, width: 1.5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: AppColors.black, size: 20),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 10,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    String title,
    IconData icon, {
    String? route,
    bool isLast = false,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.black),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
      ),
      trailing: const Icon(Symbols.chevron_right, color: AppColors.black),
      onTap: () {
        if (route != null) {
          Navigator.pushNamed(context, route);
          return;
        }

        switch (title) {
          case 'Edit Profile':
            showAppSnackBar(context, 'Edit profile opened for this demo user.');
            break;
          case 'Favorites':
            goToMainTab(context, 2);
            break;
          case 'Settings':
            showAppSnackBar(context, 'Settings are ready in demo mode.');
            break;
          case 'Help Center':
            showAppSnackBar(context, 'Help Center is ready in demo mode.');
            break;
        }
      },
    );
  }

  Widget _buildDivider() {
    return Container(height: 1.5, color: AppColors.black);
  }

  Future<void> _signOut(BuildContext context) async {
    await AuthService.instance.signOut();
    if (!context.mounted) {
      return;
    }
    Navigator.pushNamedAndRemoveUntil(context, '/auth', (route) => false);
  }
}

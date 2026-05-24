import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../core/app_actions.dart';
import '../core/app_colors.dart';
import '../core/product_repository.dart';
import '../models/product.dart';
import '../widgets/app_logo.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Symbols.menu),
          onPressed: () => showAppMenu(context),
        ),
        title: const AppBarLogo(),
        actions: [
          IconButton(
            icon: const Icon(Symbols.search),
            onPressed: () => Navigator.pushNamed(context, '/search'),
          ),
          IconButton(
            icon: const Icon(Symbols.shopping_bag),
            onPressed: () => goToMainTab(context, 3),
          ),
          IconButton(
            icon: const Icon(Symbols.notifications),
            onPressed: () => Navigator.pushNamed(context, '/notifications'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Section
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: AspectRatio(
                aspectRatio: 4 / 5,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.black, width: 1.5),
                    image: const DecorationImage(
                      image: NetworkImage(
                        'https://lh3.googleusercontent.com/aida-public/AB6AXuCtfzrQd7KRbiG4Cmw3r8JkIbzEDYemRh4xd-biu997nQB6AayErrdjb3sc12tzm9cLHrqgLGJ10hhltZQFBsljQjUn9QtMHmkbVSIiI_4Hc7dnNO6wMmr3k0fdOBMpZs6fXAl3Ugx8WQDX6u_YIZDoU82iG2P4LnWFCzy_J7mv6Zeu1n7-lAYDF_s-fD5mmwIKsUM1AcswzZbKjswyCC7etYNJuZjoJNMbstRhzu4YtE2wqSxGInBN_mTqdFP6cAOUsW6uoLineRY',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.6),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "SUMMER '24 EDIT",
                              style: Theme.of(context).textTheme.displayLarge
                                  ?.copyWith(color: AppColors.white),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Define your narrative with our latest street-inspired essentials.',
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: AppColors.white.withValues(
                                      alpha: 0.9,
                                    ),
                                  ),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () => goToMainTab(context, 1),
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 12,
                                ),
                              ),
                              child: const Text('SHOP THE COLLECTION'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Categories
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'CATEGORIES',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  TextButton(
                    onPressed: () => goToMainTab(context, 1),
                    child: Text(
                      'VIEW ALL',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: ProductRepository.categories
                    .map(
                      (category) => _buildCategoryItem(
                        context,
                        category.name,
                        category.imageUrl,
                      ),
                    )
                    .toList(),
              ),
            ),

            // Popular Now
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                'POPULAR NOW',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
            ),
            StreamBuilder<List<Product>>(
              stream: ProductRepository.instance.watchProducts(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: CircularProgressIndicator(color: AppColors.black),
                    ),
                  );
                }

                final products = (snapshot.data ?? []).take(4).toList();
                if (products.isEmpty) {
                  return _buildEmptyProducts(context);
                }

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return ProductCard(
                      product: product,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/product-detail',
                          arguments: product,
                        );
                      },
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 40),

            // Newsletter
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.black,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.black, width: 1.5),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Symbols.auto_awesome,
                      size: 48,
                      color: AppColors.lavender,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'JOIN THE LEEZZA CULT',
                      style: Theme.of(context).textTheme.headlineLarge
                          ?.copyWith(color: AppColors.white),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Exclusive drops, editorial previews, and early access to sales.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.white.withValues(alpha: 0.7),
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      decoration: const InputDecoration(hintText: 'YOUR EMAIL'),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => showAppSnackBar(
                          context,
                          'You are subscribed to LEEZZA updates.',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.lavender,
                          foregroundColor: AppColors.black,
                        ),
                        child: const Text('SUBSCRIBE'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 100), // Space for bottom nav
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyProducts(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.black, width: 1.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          'No products found.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }

  Widget _buildCategoryItem(
    BuildContext context,
    String label,
    String imageUrl,
  ) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: InkWell(
        onTap: () => goToMainTab(context, 1),
        borderRadius: BorderRadius.circular(48),
        child: Column(
          children: [
            Container(
              width: 80,
              height: 80,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.black, width: 1.5),
              ),
              child: ClipOval(
                child: Image.network(imageUrl, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label.toUpperCase(),
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

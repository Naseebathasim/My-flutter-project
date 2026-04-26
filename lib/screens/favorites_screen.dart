import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../core/app_colors.dart';
import '../widgets/product_card.dart';
import '../models/product.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Demo products for favorites
    final favProducts = mockProducts.take(4).toList();

    return Scaffold(
      backgroundColor: AppColors.lavender,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Symbols.menu, color: AppColors.black),
          onPressed: () {},
        ),
        title: Text(
          'LEEZZA',
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
            fontStyle: FontStyle.italic,
            fontSize: 24,
            letterSpacing: -2,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Symbols.search, color: AppColors.black),
            onPressed: () => Navigator.pushNamed(context, '/search'),
          ),
          IconButton(
            icon: const Icon(Symbols.shopping_bag, color: AppColors.black),
            onPressed: () => Navigator.pushNamed(context, '/home', arguments: 3),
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
            Text('FAVORITES', style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 32)),
            Text('${favProducts.length} Items Saved', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black54)),
            const SizedBox(height: 24),
            
            // Product Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.65,
              ),
              itemCount: favProducts.length,
              itemBuilder: (context, index) {
                return ProductCard(
                  product: favProducts[index],
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/product-detail',
                      arguments: favProducts[index],
                    );
                  },
                );
              },
            ),
            
            const SizedBox(height: 40),
            
            // Suggestions Banner
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 160,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.black,
                      border: Border.all(color: AppColors.black, width: 1.5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('COMPLETE THE LOOK', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14)),
                        const Text('Curated sets based on your faves.', style: TextStyle(color: Colors.white70, fontSize: 10)),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text('SEE SETS', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 10)),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    height: 160,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      border: Border.all(color: AppColors.black, width: 1.5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('FLASH SALE', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                        const Text('20% off accessories.', style: TextStyle(color: Colors.black45, fontSize: 10)),
                        const SizedBox(height: 12),
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: AppColors.lavender,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.black, width: 1.5),
                          ),
                          child: const Center(child: Text('20%', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16))),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}

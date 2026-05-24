import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../core/app_actions.dart';
import '../core/app_colors.dart';
import '../core/product_repository.dart';
import '../models/product.dart';
import '../widgets/app_logo.dart';
import '../widgets/product_card.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  String? _selectedCategory;
  bool _sortLowToHigh = true;

  List<Product> _visibleProducts(List<Product> allProducts) {
    final products = allProducts
        .where(
          (product) =>
              _selectedCategory == null ||
              product.category == _selectedCategory,
        )
        .toList();

    products.sort(
      (a, b) => _sortLowToHigh
          ? a.price.compareTo(b.price)
          : b.price.compareTo(a.price),
    );
    return products;
  }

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
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('SHOP ALL', style: Theme.of(context).textTheme.displayLarge),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildFilterChip(
                  _selectedCategory ?? 'FILTER',
                  Symbols.filter_list,
                  onTap: _showFilterSheet,
                ),
                const SizedBox(width: 8),
                _buildFilterChip(
                  _sortLowToHigh ? 'LOW-HIGH' : 'HIGH-LOW',
                  Symbols.sort,
                  onTap: _toggleSort,
                ),
              ],
            ),
            const SizedBox(height: 24),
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

                final visibleProducts = _visibleProducts(snapshot.data ?? []);
                if (visibleProducts.isEmpty) {
                  return _buildEmptyProducts(context);
                }

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: visibleProducts.length,
                  itemBuilder: (context, index) {
                    final product = visibleProducts[index];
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
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  void _toggleSort() {
    setState(() {
      _sortLowToHigh = !_sortLowToHigh;
    });
  }

  void _showFilterSheet() {
    final categories = ProductRepository.categories.map(
      (category) => category.name,
    );

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.lavender,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (sheetContext) {
        Widget categoryTile(String label, String? category) {
          final isSelected = _selectedCategory == category;
          return ListTile(
            title: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
            trailing: isSelected ? const Icon(Symbols.check) : null,
            onTap: () {
              setState(() {
                _selectedCategory = category;
              });
              Navigator.pop(sheetContext);
            },
          );
        }

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'FILTER BY CATEGORY',
                  style: TextStyle(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 8),
                categoryTile('All Products', null),
                for (final category in categories)
                  categoryTile(category, category),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyProducts(BuildContext context) {
    return Container(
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
    );
  }

  Widget _buildFilterChip(
    String label,
    IconData icon, {
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.black, width: 1.5),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18),
            const SizedBox(width: 8),
            Text(
              label.toUpperCase(),
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}

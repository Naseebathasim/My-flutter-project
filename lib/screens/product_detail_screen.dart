import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../core/app_actions.dart';
import '../core/app_colors.dart';
import '../models/product.dart';
import '../widgets/app_logo.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late String _selectedSize;
  late String _selectedColor;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _selectedSize = widget.product.sizes.contains('M')
        ? 'M'
        : widget.product.sizes.first;
    _selectedColor = widget.product.colors.isEmpty
        ? '#000000'
        : widget.product.colors.first;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Symbols.arrow_back),
          onPressed: () => Navigator.pop(context),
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
            // Breadcrumbs
            Text(
              'SHOP > APPAREL > ${widget.product.name.toUpperCase()}',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.black.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: 16),

            // Product Image
            AspectRatio(
              aspectRatio: 4 / 5,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.black, width: 1.5),
                  image: DecorationImage(
                    image: NetworkImage(widget.product.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 16,
                      right: 16,
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.black,
                            width: 1.5,
                          ),
                        ),
                        child: IconButton(
                          icon: Icon(
                            _isFavorite
                                ? Symbols.favorite
                                : Symbols.favorite_border,
                            fill: _isFavorite ? 1 : 0,
                          ),
                          onPressed: () {
                            setState(() {
                              _isFavorite = !_isFavorite;
                            });
                            showAppSnackBar(
                              context,
                              _isFavorite
                                  ? 'Added to favorites.'
                                  : 'Removed from favorites.',
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Thumbnails (Mock)
            Row(
              children: [
                _buildThumbnail(widget.product.imageUrl, true),
                const SizedBox(width: 12),
                _buildThumbnail(widget.product.imageUrl, false),
                const SizedBox(width: 12),
                _buildThumbnail(widget.product.imageUrl, false),
              ],
            ),
            const SizedBox(height: 24),

            // Product Info
            Text(
              'NEW ARRIVAL',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.black.withValues(alpha: 0.5),
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.product.name.toUpperCase(),
              style: Theme.of(context).textTheme.displayLarge,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  '\$${widget.product.price.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(width: 16),
                const Icon(Symbols.star, size: 16, fill: 1),
                const SizedBox(width: 4),
                Text(
                  '4.9 (124 reviews)',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Description
            Text(
              widget.product.description,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.black.withValues(alpha: 0.8),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 32),

            // Color Selector
            Text(
              'COLOR: ${_selectedColor.toUpperCase()}',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 12),
            Row(
              children: widget.product.colors.map((colorHex) {
                final isSelected = colorHex == _selectedColor;
                return Padding(
                  padding: const EdgeInsets.only(right: 12.0),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _selectedColor = colorHex;
                      });
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Color(
                          int.parse(colorHex.replaceFirst('#', '0xFF')),
                        ),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.black,
                          width: isSelected ? 3 : 1.5,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 32),

            // Size Selector
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('SIZE', style: Theme.of(context).textTheme.labelLarge),
                TextButton(
                  onPressed: () => showSizeGuide(context),
                  child: const Text(
                    'Size Guide',
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      color: AppColors.black,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: widget.product.sizes.map((size) {
                final isSelected = size == _selectedSize;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          _selectedSize = size;
                        });
                      },
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        height: 50,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.black : AppColors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.black
                                : AppColors.black.withValues(alpha: 0.1),
                            width: 1.5,
                          ),
                        ),
                        child: Text(
                          size,
                          style: TextStyle(
                            color: isSelected
                                ? AppColors.white
                                : AppColors.black,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 40),

            // Add to Bag
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    barrierColor: Colors.black26,
                    builder: (BuildContext dialogContext) {
                      Future.delayed(const Duration(seconds: 1), () {
                        if (!dialogContext.mounted) {
                          return;
                        }
                        if (Navigator.canPop(dialogContext)) {
                          Navigator.pop(dialogContext);
                        }
                      });
                      return Dialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: AppColors.black,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppColors.lavender,
                              width: 1,
                            ),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Symbols.check_circle,
                                color: AppColors.lavender,
                                size: 48,
                                fill: 1,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'ADDED TO BAG',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(color: AppColors.white),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Check your items in the bag.',
                                style: TextStyle(
                                  color: AppColors.white.withValues(alpha: 0.7),
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 24),
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    goToMainTab(context, 3);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.lavender,
                                    foregroundColor: AppColors.black,
                                  ),
                                  child: const Text('VIEW BAG'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('ADD TO BAG'),
                    const SizedBox(width: 12),
                    const Icon(Symbols.shopping_bag),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Shipping Info
            Row(
              children: [
                Expanded(
                  child: _buildInfoCard(
                    Symbols.local_shipping,
                    'Free Shipping',
                    'On orders over \$150',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildInfoCard(
                    Symbols.replay,
                    '30-Day Returns',
                    'Hassle-free exchange',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),

            // Construction
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.black, width: 1.5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'THE CONSTRUCTION',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Our Urban Arch series uses a unique garment-dye process that results in a soft, broken-in feel and a vintage aesthetic that gets better with every wash.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.black.withValues(alpha: 0.7),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildSpec('100%', 'Cotton'),
                      _buildSpec('Heavy', 'Weight'),
                      _buildSpec('Ethical', 'Production'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 120),
          ],
        ),
      ),
    );
  }

  Widget _buildThumbnail(String imageUrl, bool isActive) {
    return Container(
      width: 70,
      height: 90,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isActive
              ? AppColors.black
              : AppColors.black.withValues(alpha: 0.2),
          width: 1.5,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: Opacity(
          opacity: isActive ? 1.0 : 0.6,
          child: Image.network(imageUrl, fit: BoxFit.cover),
        ),
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.black, width: 1.5),
      ),
      child: Row(
        children: [
          Icon(icon, size: 24),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(subtitle, style: const TextStyle(fontSize: 8)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpec(String value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        Text(
          label.toUpperCase(),
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}

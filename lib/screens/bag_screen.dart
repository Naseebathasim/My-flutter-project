import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../core/app_colors.dart';
import '../models/product.dart';

class BagScreen extends StatelessWidget {
  const BagScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Symbols.menu),
          onPressed: () {},
        ),
        title: const Text('LEEZZA'),
        actions: [
          IconButton(
            icon: const Icon(Symbols.search),
            onPressed: () => Navigator.pushNamed(context, '/search'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('YOUR BAG', style: Theme.of(context).textTheme.displayLarge),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.black,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '2 ITEMS',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Cart Items
            _buildCartItem(context, mockProducts[4], 'Oversized / Lavender'),
            const SizedBox(height: 16),
            _buildCartItem(context, mockProducts[3], 'Tech-Shell / Ink Black'),
            const SizedBox(height: 24),

            // Order Summary
            Row(
              children: [
                Expanded(
                  child: _buildSummaryCard('SUBTOTAL', '\$234.00'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildSummaryCard('SHIPPING', 'FREE'),
                ),
              ],
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 104,
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
        decoration: BoxDecoration(
          color: AppColors.lavender,
          border: Border(
            top: BorderSide(color: AppColors.black.withOpacity(0.1), width: 1),
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.black,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.black, width: 1.5),
          ),
          child: InkWell(
            onTap: () {
              Navigator.pushNamed(context, '/checkout');
            },
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'CHECKOUT',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.white),
                  ),
                  Row(
                    children: [
                      Text(
                        '\$234.00',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.white),
                      ),
                      const SizedBox(width: 12),
                      const Icon(Symbols.arrow_forward, color: AppColors.white),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCartItem(BuildContext context, Product product, String details) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.black, width: 1.5),
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 100,
              decoration: BoxDecoration(
                border: const Border(right: BorderSide(color: AppColors.black, width: 1.5)),
                image: DecorationImage(
                  image: NetworkImage(product.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.name,
                                style: Theme.of(context).textTheme.headlineMedium,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                details.toUpperCase(),
                                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                      color: AppColors.black.withOpacity(0.6),
                                    ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: Icon(Symbols.close, size: 20, color: AppColors.black.withOpacity(0.4)),
                          onPressed: () {},
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppColors.black, width: 1.5),
                          ),
                          child: Row(
                            children: [
                              _buildQtyBtn('-'),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 12.0),
                                child: Text('1', style: TextStyle(fontWeight: FontWeight.w700)),
                              ),
                              _buildQtyBtn('+'),
                            ],
                          ),
                        ),
                        Text(
                          '\$${product.price.toStringAsFixed(2)}',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQtyBtn(String label) {
    return Container(
      width: 24,
      height: 24,
      alignment: Alignment.center,
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
    );
  }

  Widget _buildSummaryCard(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.black, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.black)),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}

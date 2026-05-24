import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../core/app_actions.dart';
import '../core/app_colors.dart';
import '../core/product_repository.dart';
import '../models/product.dart';
import '../widgets/app_logo.dart';

class BagScreen extends StatefulWidget {
  const BagScreen({super.key});

  @override
  State<BagScreen> createState() => _BagScreenState();
}

class _BagItem {
  final Product product;
  final String details;
  int quantity;

  _BagItem({required this.product, required this.details}) : quantity = 1;
}

class _BagScreenState extends State<BagScreen> {
  final List<_BagItem> _items = [];
  bool _hasLoadedPreviewItems = false;

  int get _itemCount => _items.fold(0, (total, item) => total + item.quantity);

  double get _subtotal => _items.fold(
    0,
    (total, item) => total + (item.product.price * item.quantity),
  );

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
        ],
      ),
      body: StreamBuilder<List<Product>>(
        stream: ProductRepository.instance.watchProducts(),
        builder: (context, snapshot) {
          if (!_hasLoadedPreviewItems &&
              snapshot.hasData &&
              snapshot.data!.isNotEmpty) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted || _hasLoadedPreviewItems) {
                return;
              }

              setState(() {
                _hasLoadedPreviewItems = true;
                _items.addAll(
                  snapshot.data!
                      .take(2)
                      .map(
                        (product) => _BagItem(
                          product: product,
                          details:
                              '${product.category} / ${product.colors.isEmpty ? 'Default' : product.colors.first}',
                        ),
                      ),
                );
              });
            });
          }

          if (snapshot.connectionState == ConnectionState.waiting &&
              _items.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.black),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'YOUR BAG',
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.black,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '$_itemCount ${_itemCount == 1 ? 'ITEM' : 'ITEMS'}',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Cart Items
                if (_items.isEmpty)
                  _buildEmptyBag(context)
                else
                  for (var index = 0; index < _items.length; index++) ...[
                    _buildCartItem(context, index),
                    const SizedBox(height: 16),
                  ],
                const SizedBox(height: 24),

                // Order Summary
                Row(
                  children: [
                    Expanded(
                      child: _buildSummaryCard(
                        'SUBTOTAL',
                        '\$${_subtotal.toStringAsFixed(2)}',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: _buildSummaryCard('SHIPPING', 'FREE')),
                  ],
                ),
                const SizedBox(height: 40),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        height: 104,
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
        decoration: BoxDecoration(
          color: AppColors.lavender,
          border: Border(
            top: BorderSide(
              color: AppColors.black.withValues(alpha: 0.1),
              width: 1,
            ),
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
              if (_items.isEmpty) {
                goToMainTab(context, 1);
              } else {
                Navigator.pushNamed(context, '/checkout', arguments: _subtotal);
              }
            },
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _items.isEmpty ? 'SHOP NOW' : 'CHECKOUT',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        '\$${_subtotal.toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(color: AppColors.white),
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

  Widget _buildEmptyBag(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.black, width: 1.5),
      ),
      child: Column(
        children: [
          const Icon(Symbols.shopping_bag, size: 42),
          const SizedBox(height: 12),
          Text(
            'YOUR BAG IS EMPTY',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 6),
          const Text('Add a few pieces from the shop to start checkout.'),
        ],
      ),
    );
  }

  Widget _buildCartItem(BuildContext context, int index) {
    final item = _items[index];
    final product = item.product;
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
                border: const Border(
                  right: BorderSide(color: AppColors.black, width: 1.5),
                ),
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
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineMedium,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                item.details.toUpperCase(),
                                style: Theme.of(context).textTheme.labelSmall
                                    ?.copyWith(
                                      color: AppColors.black.withValues(
                                        alpha: 0.6,
                                      ),
                                    ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            Symbols.close,
                            size: 20,
                            color: AppColors.black.withValues(alpha: 0.4),
                          ),
                          onPressed: () => _removeItem(index),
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
                            border: Border.all(
                              color: AppColors.black,
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            children: [
                              _buildQtyBtn(
                                '-',
                                () => _changeQuantity(index, -1),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12.0,
                                ),
                                child: Text(
                                  '${item.quantity}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              _buildQtyBtn(
                                '+',
                                () => _changeQuantity(index, 1),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          '\$${(product.price * item.quantity).toStringAsFixed(2)}',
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

  void _removeItem(int index) {
    final removed = _items[index].product.name;
    setState(() {
      _items.removeAt(index);
    });
    showAppSnackBar(context, '$removed removed from your bag.');
  }

  void _changeQuantity(int index, int delta) {
    final item = _items[index];
    final nextQuantity = item.quantity + delta;

    if (nextQuantity < 1) {
      _removeItem(index);
      return;
    }

    setState(() {
      item.quantity = nextQuantity;
    });
  }

  Widget _buildQtyBtn(String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 24,
        height: 24,
        child: Center(
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
          ),
        ),
      ),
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
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

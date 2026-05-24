import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../core/app_actions.dart';
import '../core/app_colors.dart';

class CheckoutScreen extends StatelessWidget {
  final double total;

  const CheckoutScreen({super.key, this.total = 234.00});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Symbols.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('CHECKOUT'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle(context, 'SHIPPING ADDRESS'),
            _buildAddressCard(context),
            const SizedBox(height: 24),
            _buildSectionTitle(context, 'PAYMENT METHOD'),
            _buildPaymentCard(context),
            const SizedBox(height: 24),
            _buildSectionTitle(context, 'ORDER SUMMARY'),
            _buildSummaryRow('Subtotal', '\$${total.toStringAsFixed(2)}'),
            _buildSummaryRow('Shipping', 'FREE'),
            _buildSummaryRow(
              'Total',
              '\$${total.toStringAsFixed(2)}',
              isTotal: true,
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/order-confirmed');
                },
                child: const Text('PLACE ORDER'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(title, style: Theme.of(context).textTheme.labelLarge),
    );
  }

  Widget _buildAddressCard(BuildContext context) {
    return InkWell(
      onTap: () => showAppSnackBar(context, 'Shipping address editor opened.'),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.black, width: 1.5),
        ),
        child: const Row(
          children: [
            Icon(Symbols.location_on, size: 24),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Naseeba',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  Text('ICST,Punanai'),
                ],
              ),
            ),
            Icon(Symbols.edit, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentCard(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, '/payment'),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.black, width: 1.5),
        ),
        child: const Row(
          children: [
            Icon(Symbols.credit_card, size: 24),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Visa **** 1234',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  Text('Expires 12/26'),
                ],
              ),
            ),
            Icon(Symbols.expand_more, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.w800 : FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.w800 : FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

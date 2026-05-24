import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../core/app_actions.dart';
import '../core/app_colors.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _paymentMethod = 'Card';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lavender,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Symbols.close, color: AppColors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'SECURE PAYMENT',
          style: Theme.of(
            context,
          ).textTheme.labelLarge?.copyWith(letterSpacing: 2),
        ),
        centerTitle: true,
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
            // Order Summary Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.4),
                border: Border.all(color: AppColors.black, width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'TOTAL AMOUNT',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 10,
                          color: Colors.black45,
                        ),
                      ),
                      Text(
                        '\$342.50',
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.black),
                          image: const DecorationImage(
                            image: NetworkImage(
                              'https://lh3.googleusercontent.com/aida-public/AB6AXuB8tBIPEhE8idDqgjPsrLGaZoRr1VUGTi12xCVyMYe5JjBchX3PKhe6wnTtteIrVAsIOo__TCNDZDmDBdjgvdgTEV3dX5T_NlhDtJwtJViSnj8U8GHVveAxD6KKEsyGDmbs1v3j7zN_ani_9cTA9lNh19gloEOkixkWtv-YjjbDSt18A2Y8wj4VInv19GGHwEsJwpoct2PGIYuvJi7HJmVs6qKZ5nvWckVkrUooJRARA-051TXGZHMjOcoKuktpLPi1oA_Op9ZXNZQ',
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const CircleAvatar(
                        radius: 20,
                        backgroundColor: AppColors.white,
                        child: Text(
                          '+2',
                          style: TextStyle(
                            color: AppColors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            const Text(
              'PAYMENT METHOD',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
            ),
            const SizedBox(height: 16),

            // Quick Pay
            Row(
              children: [
                Expanded(
                  child: _buildQuickPayBtn(
                    Symbols.ios_share,
                    'Apple Pay',
                    isBlack: true,
                    isSelected: _paymentMethod == 'Apple Pay',
                    onTap: () => _selectPaymentMethod('Apple Pay'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildQuickPayBtn(
                    Symbols.payments,
                    'PayPal',
                    isSelected: _paymentMethod == 'PayPal',
                    onTap: () => _selectPaymentMethod('PayPal'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Card Input
            InkWell(
              onTap: () => _selectPaymentMethod('Card'),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  border: Border.all(
                    color: AppColors.black,
                    width: _paymentMethod == 'Card' ? 3 : 1.5,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Symbols.credit_card,
                              color: AppColors.black,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'CREDIT / DEBIT CARD',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        Icon(
                          _paymentMethod == 'Card'
                              ? Symbols.check_circle
                              : Symbols.radio_button_unchecked,
                          color: AppColors.black,
                          fill: _paymentMethod == 'Card' ? 1 : 0,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _buildInputLabel('CARDHOLDER NAME'),
                    _buildTextField('ALEX RIVERA'),
                    const SizedBox(height: 16),
                    _buildInputLabel('CARD NUMBER'),
                    _buildTextField(
                      '0000 0000 0000 0000',
                      suffix: Symbols.credit_card,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildInputLabel('EXPIRY DATE'),
                              _buildTextField('MM/YY'),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildInputLabel('CVV'),
                              _buildTextField(
                                '***',
                                isPassword: true,
                                suffix: Symbols.info,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),
            // Breakdown
            _buildBreakdownItem('Subtotal', '\$325.00'),
            _buildBreakdownItem('Shipping', '\$12.50'),
            _buildBreakdownItem('Tax', '\$5.00'),
            const SizedBox(height: 32),

            // Pay Button
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/order-confirmed');
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('PAY \$342.50'),
                    SizedBox(width: 8),
                    Icon(Symbols.lock, size: 18, fill: 1),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Symbols.verified_user, size: 12, color: Colors.black26),
                SizedBox(width: 4),
                Text(
                  'SSL SECURE PAYMENT GATEWAY',
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.black26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickPayBtn(
    IconData icon,
    String label, {
    bool isBlack = false,
    bool isSelected = false,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: isBlack ? AppColors.black : AppColors.white,
          border: Border.all(
            color: AppColors.black,
            width: isSelected ? 3 : 1.5,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isBlack ? AppColors.white : AppColors.black,
              size: 28,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isBlack ? AppColors.white : AppColors.black,
                fontWeight: FontWeight.w800,
                fontSize: 10,
              ),
            ),
            if (isSelected) ...[
              const SizedBox(height: 4),
              Icon(
                Symbols.check_circle,
                size: 14,
                color: isBlack ? AppColors.white : AppColors.black,
                fill: 1,
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _selectPaymentMethod(String method) {
    setState(() {
      _paymentMethod = method;
    });
    showAppSnackBar(context, '$method selected.');
  }

  Widget _buildInputLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 10),
      ),
    );
  }

  Widget _buildTextField(
    String hint, {
    IconData? suffix,
    bool isPassword = false,
  }) {
    return TextField(
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hint,
        suffixIcon: suffix != null ? Icon(suffix, color: Colors.black26) : null,
        filled: true,
        fillColor: AppColors.lavender.withValues(alpha: 0.3),
      ),
    );
  }

  Widget _buildBreakdownItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}

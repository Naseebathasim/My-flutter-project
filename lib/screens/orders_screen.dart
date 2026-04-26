import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../core/app_colors.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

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
            const Text('ORDER HISTORY', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 32)),
            const Text('Track and manage your recent purchases', style: TextStyle(color: Colors.black54, fontSize: 14)),
            const SizedBox(height: 24),
            
            // Filter Tabs
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildTab('All Orders', isActive: true),
                  _buildTab('Active'),
                  _buildTab('Completed'),
                  _buildTab('Returned'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Order List
            _buildOrderCard(
              '#LZ-98421',
              'Delivered Aug 12, 2023',
              'Asymmetric Satin Slip Dress',
              'Midnight Black | Size: M',
              '\$89.00',
              'On the way',
              'https://lh3.googleusercontent.com/aida-public/AB6AXuDsQ0eptPjIheqEjULQcyy0OZOlUjDi7Qpt2pxfKxP9Bv88UAprRXUBU38K18Qk9VNsapdx9MXm1hBxllgf8_qhR1AdufYgeL9h3_KuMlTGUVwCO5EhdLm72RYKYP-uDB6ROrepQ_rBhB_SJpae8TPqJPgBhKb8daHlMjddmD1TK6O5-rxwkRNOk7d2teFd_8Q4MD3Ia4g4-gPCxXoFQ9OVjLjbvHr7Wq1XgFSRnLXG8GkDRmXkPiqNY63bfEvMOO-BE0NW2nJfprc',
            ),
            const SizedBox(height: 16),
            _buildOrderCard(
              '#LZ-98105',
              'Delivered Jul 28, 2023',
              'Brutalist Chain Necklace',
              'Material: Sterling Silver',
              '\$120.00',
              'Delivered',
              'https://lh3.googleusercontent.com/aida-public/AB6AXuBctKgQUgfvX0IRfXxPw6ByLTCV5sB3at2Qk5cYinJCmSaC5XL58II4uc6gmAI0LKW3-zK4y8BxKWna_1bDxPK3jpemJoTp9BYfkaxfilhwmpJhm11m3I5ZzSeh1EQthGa-UQuFVgRMtacfBtJfQarmJzSvyblza7-AH4RcnYa4FCA5U7w6FDxzXLktXlAKMoFkujDg5surh3urnI1hSRqvrgbmOodnH5JDHKOCHGEx_jSO3hPo-CeG8rM27sP2YGPvtrHsXF5GiBY',
              isDelivered: true,
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(String text, {bool isActive = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? AppColors.black : AppColors.white,
        border: Border.all(color: AppColors.black, width: 1.5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isActive ? AppColors.white : AppColors.black,
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildOrderCard(String id, String date, String title, String subtitle, String price, String status, String imageUrl, {bool isDelivered = false}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.black, width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(id, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 10, color: Colors.black26)),
                  Text(date, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: isDelivered ? Colors.black12 : AppColors.black,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.black, width: 1.5),
                ),
                child: Text(
                  status.toUpperCase(),
                  style: TextStyle(
                    color: isDelivered ? AppColors.black : AppColors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 8,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(height: 1, color: Colors.black12),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.black, width: 1.5),
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                    Text(subtitle, style: const TextStyle(color: Colors.black45, fontSize: 10)),
                  ],
                ),
              ),
              Text(price, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total: \$94.50', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
              TextButton.icon(
                onPressed: () {},
                icon: const Text('Details', style: TextStyle(color: AppColors.black, fontWeight: FontWeight.w800, fontSize: 12)),
                label: const Icon(Symbols.arrow_forward_ios, size: 12, color: AppColors.black),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

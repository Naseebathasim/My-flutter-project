import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../core/app_colors.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
          IconButton(
            icon: const Icon(Symbols.shopping_bag),
            onPressed: () => Navigator.pushNamed(context, '/home', arguments: 3),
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
                      image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuCtfzrQd7KRbiG4Cmw3r8JkIbzEDYemRh4xd-biu997nQB6AayErrdjb3sc12tzm9cLHrqgLGJ10hhltZQFBsljQjUn9QtMHmkbVSIiI_4Hc7dnNO6wMmr3k0fdOBMpZs6fXAl3Ugx8WQDX6u_YIZDoU82iG2P4LnWFCzy_J7mv6Zeu1n7-lAYDF_s-fD5mmwIKsUM1AcswzZbKjswyCC7etYNJuZjoJNMbstRhzu4YtE2wqSxGInBN_mTqdFP6cAOUsW6uoLineRY'),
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
                              Colors.black.withOpacity(0.6),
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
                              style: Theme.of(context).textTheme.displayLarge?.copyWith(color: AppColors.white),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Define your narrative with our latest street-inspired essentials.',
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.white.withOpacity(0.9)),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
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
                  Text('CATEGORIES', style: Theme.of(context).textTheme.headlineLarge),
                  TextButton(
                    onPressed: () {},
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
                children: [
                  _buildCategoryItem('Hoodies', 'https://lh3.googleusercontent.com/aida-public/AB6AXuCEdbIRSb3e__FzFKsO5Amwom_fDC9a9p02QP0jfyVC3ewsbKyRLn_7ji_smrYH1hDRyj37n7indjIzfKR5ScbA8JmuqoKJ3FShktbgmwgZWQ3-wOpiBjU0V4ZPDENBXu6qvR5xXf7JV8EsiJ2JZzjAdQ6ZAbTe4x9O04RL5OynLSmPujlz_DAM0pWzVyv-7RuHlZYh6YRUAAYJjQUQq7lI_k4KRFQiw_CshwMi790XXfIkBC0veIEhyMahRwzH90I2ALWeZo67PLU'),
                  _buildCategoryItem('Tees', 'https://lh3.googleusercontent.com/aida-public/AB6AXuB_4rn1zn1T6AV89K7Bw3YSAb2WFb9MCuxkLeZJwSWg8Yj-x89_YuA3hbkET_4pFSmY9gKJKsC-GRLkLNOa6OLl8ElDF6LvWRApxVWtCBnyUFoJnXR_SzI2W_m0k237LPoIVIF439A8pgox068MjQyTXdmRh47mc8Kl38T7hkymQwSTns5Q9jVY8vezGwZ7w-AGfxHIgGaUZPdjhi17t18PpiyigNDoTChuPrq8vQ6PZAo6q1pn6VxnC0rdkwkRpgGyv0z2puKS81s'),
                  _buildCategoryItem('Pants', 'https://lh3.googleusercontent.com/aida-public/AB6AXuBVXlCH0jgf82e2sw3qC1mziNPgTqDf5O8M1vdZxXX8gFfu3cuJUKCI6ZPm5cqV5mCQf-xLXLaPHb_EoWTql4OZfyNMsHlPizuxZi9UGPZn1B5iM-YG4I6qL0cmY20eItZNoiQE95wRM1jjBczU_jzc3SHGwT4Ij7GIwPaasOvLlee8jl2tIJwUzEo981ZQAAciQ2eIeaYM8hslbD6BXldXgsiXoTk0JQ7RRJUbrUp82gXQA03IZ2NNCwpH67xseaK-T_i8ca33iHU'),
                  _buildCategoryItem('Accessories', 'https://lh3.googleusercontent.com/aida-public/AB6AXuCiea7ZV8YnZQ_dOUk5Gyp2V-oRqU-Y4GrTUo2cclp2_NRgeKCSFf12bFDhlXWq8cP8ruvlpIudbdDIWKU8z_nNvonyGoxAAVO8WoD0Hxq_cXk2lZvHMStG8JkQvTQR1dZsTAfYXjHwPi9teEpu7sp_F-pYerEhoOoDdvIsDrySJB9790nSpPMJksbbn4v7Mp3Q3UjSpwcqmgdoT6MfYe9PT_Gyv0gDxmEZjcZOYBB0IRWxji2sdjMParMmTOAc6X9C9io37Nr-KDk'),
                ],
              ),
            ),

            // Popular Now
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text('POPULAR NOW', style: Theme.of(context).textTheme.headlineLarge),
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.65,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: 4,
              itemBuilder: (context, index) {
                return ProductCard(
                  product: mockProducts[index],
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/product-detail',
                      arguments: mockProducts[index],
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
                    const Icon(Symbols.auto_awesome, size: 48, color: AppColors.lavender),
                    const SizedBox(height: 16),
                    Text(
                      'JOIN THE LEEZZA CULT',
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(color: AppColors.white),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Exclusive drops, editorial previews, and early access to sales.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.white.withOpacity(0.7)),
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      decoration: const InputDecoration(
                        hintText: 'YOUR EMAIL',
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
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

  Widget _buildCategoryItem(String label, String imageUrl) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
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
    );
  }
}

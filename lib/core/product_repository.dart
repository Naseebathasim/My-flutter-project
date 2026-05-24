import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/product.dart';

class ProductCategory {
  final String name;
  final String imageUrl;

  const ProductCategory({required this.name, required this.imageUrl});
}

class ProductRepository {
  ProductRepository._();

  static final ProductRepository instance = ProductRepository._();

  static const List<ProductCategory> categories = [
    ProductCategory(
      name: 'Hoodies',
      imageUrl:
          'https://images.unsplash.com/photo-1556821840-3a63f95609a7?auto=format&fit=crop&w=500&q=80',
    ),
    ProductCategory(
      name: 'Tees',
      imageUrl:
          'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&w=500&q=80',
    ),
    ProductCategory(
      name: 'Shirts',
      imageUrl:
          'https://images.unsplash.com/photo-1603252109303-2751441dd157?auto=format&fit=crop&w=500&q=80',
    ),
    ProductCategory(
      name: 'Jackets',
      imageUrl:
          'https://images.unsplash.com/photo-1543076447-215ad9ba6923?auto=format&fit=crop&w=500&q=80',
    ),
    ProductCategory(
      name: 'Pants',
      imageUrl:
          'https://images.unsplash.com/photo-1624378439575-d8705ad7ae80?auto=format&fit=crop&w=500&q=80',
    ),
    ProductCategory(
      name: 'Accessories',
      imageUrl:
          'https://images.unsplash.com/photo-1506629905607-d9c297d92247?auto=format&fit=crop&w=500&q=80',
    ),
  ];

  final CollectionReference<Map<String, dynamic>> _products = FirebaseFirestore
      .instance
      .collection('products');

  Stream<List<Product>> watchProducts() {
    return _products.orderBy('sortOrder').snapshots().map((snapshot) {
      return snapshot.docs.map(Product.fromFirestore).toList();
    });
  }
}

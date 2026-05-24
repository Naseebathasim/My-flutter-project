import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final List<String> colors;
  final List<String> sizes;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.colors = const [],
    this.sizes = const ['XS', 'S', 'M', 'L', 'XL'],
    required this.category,
  });

  factory Product.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};

    return Product(
      id: doc.id,
      name: data['name'] as String? ?? '',
      description: data['description'] as String? ?? '',
      price: (data['price'] as num?)?.toDouble() ?? 0,
      imageUrl: data['imageUrl'] as String? ?? '',
      colors: _stringList(data['colors']),
      sizes: _stringList(
        data['sizes'],
        fallback: const ['XS', 'S', 'M', 'L', 'XL'],
      ),
      category: data['category'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'colors': colors,
      'sizes': sizes,
      'category': category,
    };
  }
}

List<String> _stringList(Object? value, {List<String> fallback = const []}) {
  if (value is! List) {
    return fallback;
  }

  final items = value.whereType<String>().toList();
  return items.isEmpty ? fallback : items;
}

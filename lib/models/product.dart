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
}

final List<Product> mockProducts = [
  Product(
    id: '1',
    name: 'Oversized Linen Shirt',
    description: 'A relaxed linen shirt perfect for summer days.',
    price: 85.00,
    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuC36cWyiW_yniXj3b-QoACAMR4C9QX5DusUBMy3fOjVJzuqH-xB_3g5CjmDQNX4HNfBfnwezf92tp9-KRWVQ1tflI4LaQkBH1-Bb3bsCx6-aE-pYLWgNPxqnH4dud6HeLSa_XqJQiKN3XiJYR_zfZqVHeq3Wod5Yy8BPvl8YjJwkYWlJlz-JMwD67k_5GV9fKVAymWaH-E06GSDy23fH4oDQwvLd3HWMAU4hmUWkdLRY8mMWNgBuxIdd9EcmVFa4Yrhw3zRKc99QOw',
    colors: ['#000000', '#E6C7F1', '#FFFFFF'],
    category: 'Shirts',
  ),
  Product(
    id: '2',
    name: 'Studio Leather Bag',
    description: 'Minimalist leather bag with premium gold hardware.',
    price: 120.00,
    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBGLQXu07dSq99mNGI8dHQp90zWT8kREd2luGMVDjRl1m4auBn3rx2KZs5k1wL27Q0bMt2RPvNBWgnwSlNcYg2x8Z6PX1_3e6y2vCOkWTW0NZLkysaVlnXcKB1f8J_0E18HgxbrMZsRd8DfavRPukKTd32eZfwlzv51YZ1dBJbSemrhzL4YRVI2LJxIPOPbxSZdWqskFzo_9ckg9F-D9DFVcLfSOaqR1XQetMLh4nheSFMYwoWvk6FKdLYISHww-s27PQrI2IjV0xQ',
    colors: ['#000000', '#E3E2E2'],
    category: 'Accessories',
  ),
  Product(
    id: '3',
    name: 'Logo Graphic Tee',
    description: 'Heavyweight cotton tee with modern typography.',
    price: 45.00,
    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBDFbJ5G3O00y7geWsNvragOjTXQTiUbOW9W5jO1MSqWGi1GXQgH8CTTWQ9ct59rFh26lggZT4yG7aj3HYWWrKtj9WSEE89XrlsLJmzNuMh_kE7BIdJc6pcqMS0sTniRkbH3Kn3oE48eiEYYcmNpTUHwxXWJQKWdlCduE6KNyR6XYFHBloZ3Unwd1IskfSpz8jffbowz8AXq_KafF1d2f3Q1z5njiSbtBo_Q2EpGIi6Z7n--ZfBMJBiJLjW3FeRqT5rB73EnSeXVV8',
    colors: ['#000000'],
    category: 'Tees',
  ),
  Product(
    id: '4',
    name: 'Denim Trucker Jacket',
    description: 'Classic oversized denim jacket with distressed details.',
    price: 155.00,
    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCZQB3k_SNgIex3_K4NfoVyiPdUa4hhvwVOTSnZ1ddMM63mfEzx1iwuBUU5ye-6XV_OqmBf9dRKTHjk5PnemmFRaOzoj2VSpSB0_i603MwGsI3K2y6IbEHa8pS9amq2QSxsnNVNPMIQseG9ZWzyKci6weyEF_seE5ydC-tcQnvzo-crbk0rOAsScHxkxyobuMbfqBxOCDoB-kJnRnIS0Z7x8enR1EAzmD1hh1MK3hgvqwuhXCQ1GqNKK_PckSmNQdyxZvtwu2wCsLw',
    colors: ['#C6C6C6', '#000000'],
    category: 'Jackets',
  ),
  Product(
    id: '5',
    name: 'FlexMode Hoodie',
    description: 'Urban Arch heavy-weight cotton fleece hoodie.',
    price: 89.00,
    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuC30sCWLyOyypiqZgktpJE1K9JkegHOv0q9vary9riOCvFgEjbgSp_r917sxI71AdmDgLtGo-8E_tryfydXLsxhpstzZMawV6mBE5jEgLdX1u8DUvBzQJTDEWqfGIBMaJe4qpxymIYq6E6kaz52zMXXmNnhMLX1OtPs1Qe7yspJK53Gqkaz2Zz2XWbkZ7fmW-ixropwFbRZSDvhlnDw_7wnSxsHlFk70_Vbk4qg1q-3VOD9nwxISPmwuujYvoSOBEiy-FUIJpwZ_V0',
    colors: ['#E6C7F1', '#000000'],
    category: 'Hoodies',
  ),
];

import 'package:flutter/material.dart';

class Product {
  final String name;
  final int price; // dalam Rupiah (contoh: 15999000)
  final String imagePath;
  final double rating; // 1.0 - 5.0
  final int? oldPrice; // untuk diskon (opsional)

  const Product({
    required this.name,
    required this.price,
    required this.imagePath,
    this.rating = 4.5,
    this.oldPrice,
  });
}

class Category {
  final String name;
  final IconData icon;
  final Color color;

  const Category({required this.name, required this.icon, required this.color});
}

// DATA FINAL — SUDAH DI-PER-CANTIK MAKSIMAL
final List<Category> categories = [
  const Category(
    name: "Laptop",
    icon: Icons.laptop_mac,
    color: Colors.deepPurple,
  ),
  const Category(
    name: "Smartphone",
    icon: Icons.smartphone,
    color: Colors.blue,
  ),
  const Category(
    name: "Aksesoris",
    icon: Icons.headset_mic,
    color: Colors.pink,
  ),
];

final Map<String, List<Product>> productsByCategory = {
  "Laptop": [
    const Product(
      name: "Acer Predator Helios 300",
      price: 25999000,
      imagePath: "assets/images/laptop1.jpg",
      rating: 4.8,
    ),
    const Product(
      name: "Lenovo LOQ 15 RTX 4060",
      price: 15999000,
      imagePath: "assets/images/laptop2.jpg",
      rating: 4.7,
    ),
    const Product(
      name: "Lenovo Legion 5 Pro",
      price: 34999000,
      imagePath: "assets/images/laptop3.jpg",
      rating: 4.9,
    ),
    const Product(
      name: "ASUS TUF Gaming F15",
      price: 13499000,
      imagePath: "assets/images/laptop4.jpg",
      rating: 4.6,
    ),
    const Product(
      name: "ASUS ROG Strix Scar 16",
      price: 45999000,
      imagePath: "assets/images/laptop5.jpg",
      rating: 5.0,
    ),
    const Product(
      name: "Acer Nitro V15",
      price: 10999000,
      imagePath: "assets/images/laptop6.jpg",
      rating: 4.5,
    ),
  ],
  "Smartphone": [
    const Product(
      name: "iPhone 11 128GB",
      price: 5499000,
      imagePath: "assets/images/hp1.jpg",
      rating: 4.7,
    ),
    const Product(
      name: "iPhone 12 Pro Max",
      price: 8999000,
      imagePath: "assets/images/hp2.jpeg",
      rating: 4.8,
    ),
    const Product(
      name: "Samsung S24 Ultra 512GB",
      price: 21999000,
      imagePath: "assets/images/hp3.jpg",
      rating: 4.9,
    ),
    const Product(
      name: "iPhone 13 128GB",
      price: 7999000,
      imagePath: "assets/images/hp4.jpg",
      rating: 4.8,
    ),
    const Product(
      name: "iPhone 15 128GB",
      price: 14499000,
      imagePath: "assets/images/hp5.jpg",
      rating: 4.9,
    ),
    const Product(
      name: "Vivo X200 Pro",
      price: 13999000,
      imagePath: "assets/images/hp6.jpg",
      rating: 4.6,
    ),
  ],
  "Aksesoris": [
    const Product(
      name: "TWS JETE OpenBuds",
      price: 399000,
      imagePath: "assets/images/aks1.jpg",
      rating: 4.5,
    ),
    const Product(
      name: "Speaker JBL Flip 6",
      price: 1999000,
      imagePath: "assets/images/aks2.jpg",
      rating: 4.8,
    ),
    const Product(
      name: "Soundbar Polytron",
      price: 3499000,
      imagePath: "assets/images/aks3.jpg",
      rating: 4.6,
    ),
    const Product(
      name: "Xiaomi TV Box S",
      price: 899000,
      imagePath: "assets/images/aks4.jpg",
      rating: 4.7,
    ),
    const Product(
      name: "AC Sharp 1/2 PK",
      price: 3599000,
      imagePath: "assets/images/aks5.jpg",
      rating: 4.4,
    ),
    const Product(
      name: "Stop Kontak",
      price: 149000,
      imagePath: "assets/images/aks6.jpg",
      rating: 4.3,
    ),
  ],
};

// Helper: Format Rupiah tanpa package intl (pure Flutter)
String formatRupiah(int price) {
  String str = price.toString();
  List<String> parts = [];
  for (int i = str.length; i > 0; i -= 3) {
    int start = i - 3;
    if (start < 0) start = 0;
    parts.add(str.substring(start, i));
  }
  return "Rp ${parts.reversed.join('.')}";
}

// Widget bintang rating kecil
Widget buildRating(double rating) {
  return Row(
    children: List.generate(5, (i) {
      return Icon(
        i < rating ? Icons.star : Icons.star_border,
        size: 14,
        color: Colors.amber,
      );
    }),
  );
}

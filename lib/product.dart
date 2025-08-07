// lib/product.dart
class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final int rating; // Assuming rating is part of the product data

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'].toDouble(), // Ensure price is a double
      imageUrl: json['image_url'],
      rating: json['rating'] ?? 0, // Default to 0 if rating is not provided
    );
  }
}
// lib/product.dart
class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String image;
  final int rating;
  final int quantity; 

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.rating,
    required this.quantity,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] != null ? (int.tryParse(json['id'].toString()) ?? 0) : 0,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['sell_price'] as num?)?.toDouble() ?? 0.0,
      image: json['image'] ?? '',
      rating: json['rating'] != null ? int.tryParse(json['rating'].toString()) ?? 0 : 0,
      quantity: json['quantity'] != null ? int.tryParse(json['quantity'].toString()) ?? 0 : 0,
    );
  }
}
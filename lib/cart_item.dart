// lib/cart_item.dart
class CartItem {
  final int id;
  final int productId;
  final String productName; // Assuming product name is included in cart details
  final double price; // Assuming price is included
  final int quantity;

  CartItem({
    required this.id,
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'],
      productId: json['product_id'],
      productName: json['product_name'], // Adjust key based on actual API response
      price: json['price'].toDouble(), // Adjust key and ensure double
      quantity: json['quantity'],
    );
  }
}
// lib/cart_provider.dart
import 'package:flutter/material.dart';
import 'cart_item.dart'; // Import CartItem

class CartProvider with ChangeNotifier {
  final List<CartItem> _cartItems = []; // Private list of cart items

  List<CartItem> get cartItems => _cartItems; // Getter to access cart items

  // Method to add an item to the cart (will be updated later with API call)
  void addToCart(CartItem item) {
    // Check if the item already exists in the cart
    final existingItemIndex = _cartItems.indexWhere(
        (cartItem) => cartItem.productId == item.productId);

    if (existingItemIndex != -1) {
      // If item exists, update the quantity
      _cartItems[existingItemIndex] = CartItem(
        id: _cartItems[existingItemIndex].id, // Keep existing ID
        productId: item.productId,
        productName: item.productName,
        price: item.price,
        quantity: _cartItems[existingItemIndex].quantity + item.quantity, // Increment quantity
      );
    } else {
      // If item does not exist, add it to the cart
      _cartItems.add(item);
    }
    notifyListeners(); // Notify listeners about the change
  }

  // Method to clear the cart (for logout)
  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  // Method to update the cart with data from the API (will be used after fetching cart)
  void updateCart(List<CartItem> items) {
    _cartItems.clear();
    _cartItems.addAll(items);
    notifyListeners();
  }

  // Getter for the total number of items in the cart
  int get cartItemCount {
    return _cartItems.fold(0, (sum, item) => sum + item.quantity);
  }
}
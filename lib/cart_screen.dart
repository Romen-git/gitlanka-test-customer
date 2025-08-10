// lib/cart_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'api_service.dart';
import 'cart_provider.dart';
import 'cart_item.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late Future<List<CartItem>> _cartItemsFuture;

  @override
  void initState() {
    super.initState();
    _cartItemsFuture = _fetchCartItems();
  }

  Future<List<CartItem>> _fetchCartItems() async {
    try {
      final apiService = ApiService();
      final cartData = await apiService.fetchCart();
      return cartData.map((json) => CartItem.fromJson(json)).toList();
    } catch (e) {
      // Handle error
      print('Error fetching cart items: $e');
      rethrow; // Re-throw the exception to be caught by FutureBuilder
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
      ),
      body: FutureBuilder<List<CartItem>>(
        future: _cartItemsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator()); // Show loading indicator
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Your cart is empty'));
          } else {
            // Display the list of cart items
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final cartItem = snapshot.data![index];
                return ListTile(
                  // TODO: Display product image
                  title: Text(cartItem.productName),
                  subtitle: Text('Quantity: ${cartItem.quantity} - \$${(cartItem.price * cartItem.quantity).toStringAsFixed(2)}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.remove_circle_outline), // Mark onPressed as async
                    onPressed: () async {
                      // TODO: Implement remove from cart functionality
                      print('Remove ${cartItem.productName} from cart');
                      try {
                         final apiService = ApiService();
                         // Assuming removing 1 quantity at a time 
                        await apiService.removeProductFromCart(cartItem.productId, 1);

                        // If API call is successful, update the cart state in CartProvider
                        Provider.of<CartProvider>(context, listen: false).updateCart(await _fetchCartItems()); // Refetch and update cart

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${cartItem.productName} removed from cart')), // Modified message
                        );
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Failed to remove ${cartItem.productName} from cart: ${e.toString()}')),
                        );
                      }
                    },
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
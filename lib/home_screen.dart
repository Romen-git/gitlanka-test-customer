// lib/home_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'api_service.dart';
import 'product.dart';

import 'cart_provider.dart'; // Import CartProvider
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Product>> _productsFuture;

  void _showQuantityDialog(Product product) {
    int selectedQuantity = 1; // Default quantity

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Select Quantity for ${product.name}'),
          content: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.remove),
                onPressed: () {
                  if (selectedQuantity > 1) {
                    setState(() {
                      selectedQuantity--;
                    });
                  }
                },
              ),
              Text(selectedQuantity.toString()),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  setState(() {
                    selectedQuantity++;
                  });
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            ElevatedButton(
              child: const Text('Add to Cart'),
              onPressed: () {
                Navigator.of(context).pop();
                _addToCart(product.id, selectedQuantity); // Call _addToCart with selected quantity
              },
            ),
          ],
        );
      },
    );
  }

  void _addToCart(int productId, int quantity) async { // New function for adding to cart
     try {
        final apiService = ApiService();
        await apiService.addProductToCart(productId, quantity);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Product added to cart!')), // Modified message
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to add product to cart: ${e.toString()}')),
        );
      }
  }

  @override
  void initState() {
    super.initState();
    _productsFuture = _fetchProducts();
  }

  Future<List<Product>> _fetchProducts() async {
    try {
      final apiService = ApiService();
      final productData = await apiService.fetchProducts(); // This should return Future<List<dynamic>>
 return productData.map((json) => Product.fromJson(json)).toList(); // Map dynamic list to Product list
    } catch (e) {
      // Handle network or other errors
      print('Error fetching products: $e');
      rethrow; // Re-throw the exception to be caught by FutureBuilder
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          Consumer<CartProvider>( // Use Consumer to listen to CartProvider
            builder: (context, cartProvider, child) {
              return Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: () {
                      context.go('/cart');}
                  ),
                  if (cartProvider.cartItemCount > 0) // Display count if greater than 0
                    Positioned(
                      right: 5,
                      top: 5,
                      child: Container(

                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Text(
                          cartProvider.cartItemCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              print('Customer Logout');
              await ApiService().clearAuthToken();
              // Clear cart state on logout
              // ignore: use_build_context_synchronously
              Provider.of<CartProvider>(context, listen: false).clearCart(); // Clear cart in provider
              context.go('/');
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      body: FutureBuilder<List<Product>>(
        future: _productsFuture,
 builder: (context, snapshot) {
 if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No products available'));
          } else {
            // Display the list of products
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final product = snapshot.data![index];
                return Card( // Wrap with Card
                  margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0), // Add margin
                  elevation: 2.0, // Add elevation
                  child: ListTile(
                    leading: Image.network(
                      product.image != null && product.image.isNotEmpty
                          ? '${ApiService().baseUrl}/storage/${product.image}'
                          : 'https://via.placeholder.com/50x50', // Placeholder image URL
                      width: 50, height: 50, fit: BoxFit.cover),
                    title: Text(product.name),
                    subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.add_shopping_cart),
                      onPressed: () {
                         _showQuantityDialog(product); // Show quantity dialog
                      },
                    ),
                    onTap: () {
                      context.go('/home/product/${product.id}'); // Navigate to product details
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
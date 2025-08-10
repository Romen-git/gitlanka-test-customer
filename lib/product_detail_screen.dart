// lib/product_detail_screen.dart
import 'package:flutter/material.dart';

import 'api_service.dart';
import 'product.dart';
import 'cart_item.dart';
import 'package:provider/provider.dart';
import 'cart_provider.dart';

class ProductDetailScreen extends StatefulWidget {
  final int productId;
  const ProductDetailScreen({super.key, required this.productId});

  @override
  _ProductDetailScreenState createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late Future<Product> _productFuture;
  bool _isLoading = false; // Add loading state for Add to Cart button

  @override
  void initState() {
    super.initState();
    _productFuture = _fetchProductDetails();
  }

  Future<Product> _fetchProductDetails() async {
    print('Fetching product details for ID: ${widget.productId}');
    try {
      final apiService = ApiService();
      final productData = await apiService.fetchProductDetails(widget.productId);
      print('Product data received: $productData');
      return Product.fromJson(productData);
    } catch (e) {
      print('Error in _fetchProductDetails: $e');
      rethrow;
    }
  }

  void _addToCart(Product product) async { // Add async
    setState(() {
      _isLoading = true; // Set loading to true
    });
    try {
      final apiService = ApiService();
      // Assuming quantity is always 1 when adding from details screen
      await apiService.addProductToCart(product.id, 1);

       // If API call is successful, update the cart state in CartProvider
        // TODO: Fetch the actual product details to create a CartItem. For now, using dummy data.
        // In a real app, you might get updated cart details from the addProductToCart response
        final cartItem = CartItem(
          id: 0, // Dummy ID, will be updated when fetching cart
          productId: product.id,
          productName: product.name,
          price: product.price,
          quantity: 1, // Added quantity
        );
        // ignore: use_build_context_synchronously
        Provider.of<CartProvider>(context, listen: false).addToCart(cartItem); // Add to cart in provider

        // Show a success message
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${product.name} added to cart!')),
        );

    } catch (e) {
      // Handle error
      print('Error adding product to cart: $e');
       // Show an error message
       // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to add ${product.name} to cart: ${e.toString()}')),
        );
    } finally {
       setState(() {
        _isLoading = false; // Set loading to false
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
      ),
      body: FutureBuilder<Product>(
        future: _productFuture,
        builder: (BuildContext context, AsyncSnapshot<Product> snapshot) {
          print('FutureBuilder Connection State: ${snapshot.connectionState}');
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            print('FutureBuilder has error: ${snapshot.error}');
            return Center(child: Text('Error: ${snapshot.error}'));
          }
           else if (!snapshot.hasData) {
            print('FutureBuilder has no data');
            return const Center(child: Text('Product not found'));
          } else {
            print('FutureBuilder has data');
            final product = snapshot.data!;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Image.network(
                      product.image != null && product.image.isNotEmpty
                          ? '${ApiService().baseUrl}/storage/${product.image}'
                          : 'https://via.placeholder.com/200x150', // Placeholder image URL
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  Text(
                    product.name,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.green),
                  ),
                   const SizedBox(height: 8.0),
                  Text(
                    'Rating: ${product.rating}/5',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 16.0),
                  Text(
                    product.description,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16.0),
                   Center(
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : () { // Disable button when loading
                         _addToCart(product); // Call _addToCart function
                      },
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white) // Show loading indicator
                          : const Text('Add to Cart'),
                    ),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}



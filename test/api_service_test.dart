// test/api_service_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:http/http.dart' as http;

import 'package:your_app_name/api_service.dart'; // Replace with your app name

// Generate a MockClient
@GenerateMocks([http.Client])
import 'api_service_test.mocks.dart'; // Generated file

void main() {
  group('ApiService', () {
    late ApiService apiService;
    late MockClient mockClient;

    setUp(() {
      mockClient = MockClient();
      // Provide the mock client to the ApiService (you might need to modify ApiService
      // to accept an optional http.Client for testing)
      // For now, we'll create a new ApiService instance for each test.
      apiService = ApiService();
    });

    test('fetchProducts returns a list of products if the http call completes successfully', () async {
      // Arrange
      final productsJson = '[{"id": 1, "name": "Product 1", "description": "Desc 1", "price": 10.0, "image_url": "url1", "rating": 4}]';
      when(mockClient.get(Uri.parse('YOUR_LARAVEL_BACKEND_URL/api/products')))
          .thenAnswer((_) async => http.Response(productsJson, 200));

      // Act
      final products = await apiService.fetchProducts();

      // Assert
      expect(products, isA<List>());
      expect(products.length, 1);
      expect(products[0]['name'], 'Product 1');
    });

    test('fetchProducts throws an exception if the http call completes with an error', () async {
      // Arrange
      when(mockClient.get(Uri.parse('YOUR_LARAVEL_BACKEND_URL/api/products')))
          .thenAnswer((_) async => http.Response('Not Found', 404));

      // Act & Assert
      expect(() => apiService.fetchProducts(), throwsException);
    });

    // TODO: Add tests for other ApiService methods (registerCustomer, loginCustomer, addProductToCart, fetchCart, removeProductFromCart)
  });
}
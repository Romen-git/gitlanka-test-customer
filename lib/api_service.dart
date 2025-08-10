// lib/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart'; // Import shared_preferences

class ApiService {
  final String _baseUrl = 'https://645b29d6f0e6.ngrok-free.app'; // Replace with your backend URL
  String? _authToken; // To store the authentication token

  // Add a private constructor
  ApiService._privateConstructor();

  // Create a singleton instance
  static final ApiService _instance = ApiService._privateConstructor();

  // Factory constructor to return the singleton instance
  factory ApiService() {
    return _instance;
  }

  String? get authToken => _authToken;

  String get baseUrl => _baseUrl;


  // Initialize method to load token from shared preferences
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _authToken = prefs.getString('auth_token');
  }

  Future<void> _saveAuthToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  void setAuthToken(String token) {
    _authToken = token;
  }

  Future<List<dynamic>> fetchProducts() async {
    final response = await http.get(Uri.parse('$_baseUrl/api/products'));

    if (response.statusCode == 200) {
 final responseData = jsonDecode(response.body);
 if (responseData is Map<String, dynamic> && responseData['success'] == true && responseData.containsKey('data')) {
 return responseData['data'];
      } else {
 throw Exception('Failed to load products: Invalid response format or data missing');
      }
    } else {
 throw Exception('Failed to load products: ${response.statusCode}');
    }
  }

  Future<Map<String, dynamic>> registerCustomer(Map<String, dynamic> customerData) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/api/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(customerData),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to register customer');
    }
  }

  Future<Map<String, dynamic>> loginCustomer(Map<String, dynamic> loginData) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/api/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(loginData),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data.containsKey('token')) {
        setAuthToken(data['token']);
        return data;
      } else {
        throw Exception('Login failed: Token not received');
      }
    } else {
      throw Exception('Failed to login');
    }
  }

  Future<void> clearAuthToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    _authToken = null;
  }

  Future<Map<String, dynamic>> addProductToCart(int productId, int quantity) async {
    if (_authToken == null) {
      throw Exception('Authentication token not available. Please login.');
    }

    final response = await http.post(
      Uri.parse('$_baseUrl/api/cart/add'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_authToken',
      },
      body: jsonEncode({
        'product_id': productId,
        'quantity': quantity,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else if (response.statusCode == 401) {
      throw Exception('Unauthorized. Please login again.');
    }
    else {
      throw Exception('Failed to add product to cart');
    }
  }

  Future<List<dynamic>> fetchCart() async {
    if (_authToken == null) {
      throw Exception('Authentication token not available. Please login.');
    }

    // TODO: Replace with your actual fetch cart endpoint
    final response = await http.get(
      Uri.parse('$_baseUrl/api/cart'), // Placeholder endpoint
      headers: {
        'Authorization': 'Bearer $_authToken',
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else if (response.statusCode == 401) {
      throw Exception('Unauthorized. Please login again.');
    } else {
      throw Exception('Failed to fetch cart');
    }
  }

  Future<Map<String, dynamic>> fetchProductDetails(int productId) async {
    // TODO: Replace with your actual fetch product details endpoint
    final response = await http.get(
      Uri.parse('$_baseUrl/api/products/$productId'), // Placeholder endpoint
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      // Handle non-200 status codes
      String errorMessage = 'Failed to fetch product details';
      try {
        final errorResponse = jsonDecode(response.body);
        if (errorResponse is Map<String, dynamic> && errorResponse.containsKey('message')) {
          errorMessage = errorResponse['message'];
        }
      } catch (e) {
        // Ignore JSON parsing errors if the response body is not JSON
      }
      throw Exception(errorMessage);
    }
  }

  Future<Map<String, dynamic>> removeProductFromCart(int productId, int quantity) async {
    if (_authToken == null) {
      throw Exception('Authentication token not available. Please login.');
    }

    // TODO: Replace with your actual remove from cart endpoint
    final response = await http.post(
      Uri.parse('$_baseUrl/api/cart/remove'), // Placeholder endpoint
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_authToken',
      },
      body: jsonEncode({
        'product_id': productId,
        'quantity': quantity,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else if (response.statusCode == 401) {
      throw Exception('Unauthorized. Please login again.');
    } else {
      throw Exception('Failed to remove product from cart');
    }
  }

  Future<Map<String, dynamic>> fetchProfile() async {
    if (_authToken == null) {
      throw Exception('Authentication token not available. Please login.');
    }

    // TODO: Replace with your actual fetch profile endpoint
    final response = await http.get(
      Uri.parse('$_baseUrl/api/profile'), // Placeholder endpoint
      headers: {
        'Authorization': 'Bearer $_authToken',
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else if (response.statusCode == 401) {
      throw Exception('Unauthorized. Please login again.');
    } else {
      throw Exception('Failed to fetch profile');
    }
  }

  Future<Map<String, dynamic>> updateProfile(Map<String, dynamic> profileData) async {
    if (_authToken == null) {
      throw Exception('Authentication token not available. Please login.');
    }

    // TODO: Replace with your actual update profile endpoint
    final response = await http.put( // Assuming PUT request for update
      Uri.parse('$_baseUrl/api/profile'), // Placeholder endpoint
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_authToken',
      },
      body: jsonEncode(profileData),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else if (response.statusCode == 401) {
      throw Exception('Unauthorized. Please login again.');
    } else {
      throw Exception('Failed to update profile');
    }
  }
}
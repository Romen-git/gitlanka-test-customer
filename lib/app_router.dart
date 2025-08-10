import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

import 'login_screen.dart';
import 'registration_screen.dart';
import 'home_screen.dart';
import 'product_detail_screen.dart'; // Import the actual product detail screen
import 'cart_screen.dart'; // Import cart_screen
import 'api_service.dart'; // Import api_service

final GoRouter appRouter = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        // Redirect to home if token exists, otherwise show login
        return ApiService().authToken != null ? const HomeScreen() : const LoginScreen();
      },
      routes: <RouteBase>[
        GoRoute(
          path: 'register',
          builder: (BuildContext context, GoRouterState state) {
             // Redirect to home if token exists, otherwise show registration
            return ApiService().authToken != null ? const HomeScreen() : const RegistrationScreen();
          },
        ),
        GoRoute(
          path: 'home',
          builder: (BuildContext context, GoRouterState state) {
            // Protect home route: redirect to login if no token
            return ApiService().authToken != null ? const HomeScreen() : const LoginScreen();
          },
          routes: <RouteBase>[
             GoRoute(
              path: 'product/:id', // Route for product details
              builder: (BuildContext context, GoRouterState state) {
                final String productId = state.pathParameters['id']!;
                return ProductDetailScreen(productId: int.parse(productId)); // Pass product ID to detail screen and parse as int
              },
            ),
          ],
        ),
        GoRoute(
          path: 'cart', // Add route for cart screen
          builder: (BuildContext context, GoRouterState state) {
            return ApiService().authToken != null ? const CartScreen() : const LoginScreen();
          },
        ),
      ],
    ),
  ],
  // Optional: Add a redirect for the root path
  redirect: (context, state) {
    final bool loggedIn = ApiService().authToken != null;
    final bool loggingIn = state.uri.path == '/';
    final bool registering = state.uri.path == '/register';

    // If the user is not logged in and is not on the login or registration page,
    // redirect to the login page.
    if (!loggedIn && !(loggingIn || registering)) {
      return '/';
    }
    // If the user is logged in and is on the login or registration page,
    // redirect to the home page.
    if (loggedIn && (loggingIn || registering)) {
      return '/home';
    }
     // Redirect to login if trying to access cart without being logged in
    final bool inCart = state.uri.path == '/cart';
    if (!loggedIn && inCart) {
       return '/';
    }
    // No redirect needed
    return null;
  },
);
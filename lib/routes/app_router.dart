import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:smk_product_app/pages/cart_page.dart';
import 'package:smk_product_app/pages/checkout_page.dart';
import 'package:smk_product_app/pages/data_product.dart';
import 'package:smk_product_app/pages/error_page.dart';
import 'package:smk_product_app/pages/formProduct.dart';
import 'package:smk_product_app/pages/login.dart';
import 'package:smk_product_app/pages/register.dart';
import '../pages/home_page.dart';
import '../pages/detail_page.dart';
import 'app_routes.dart';
import '../pages/profile_page.dart';
import '../providers/auth_provider.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.productsPath,
  errorBuilder: (context, state) =>
      const ErrorPage(), // Halaman error untuk route yang tidak ditemukan
  redirect: (context, state) {
    // Cek status login
    final authProvider = context.read<AuthProvider>();
    final isLoggedIn = authProvider.isLoggedIn;
    final isGoingToLogin = state.matchedLocation == AppRoutes.loginPath;
    final isGoingToRegister = state.matchedLocation == AppRoutes.registerPath;

    // Jika belum login dan mencoba akses halaman proteksi, arahkan ke login
    if (!isLoggedIn && !isGoingToLogin && !isGoingToRegister) {
      return AppRoutes.loginPath;
    }

    // Jika sudah login dan mencoba akses login/register, arahkan ke home
    if (isLoggedIn && (isGoingToLogin || isGoingToRegister)) {
      return AppRoutes.productsPath;
    }

    return null;
  },
  routes: [
    GoRoute(
      name: AppRoutes.productsName,
      path: AppRoutes.productsPath,
      builder: (context, state) => const HomePage(),
      routes: [
        GoRoute(
          name: AppRoutes.productDetailName,
          path: AppRoutes.productDetailPath,
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return DetailPage(productId: id);
          },
        ),
      ],
    ),
    GoRoute(
      name: AppRoutes.profileName,
      path: AppRoutes.profilePath,
      builder: (context, state) => ProfilePage(),
    ),
    GoRoute(
      name: AppRoutes.dataProductName,
      path: AppRoutes.dataProductPath,
      builder: (context, state) => DataProductPage(),
      routes: [
        GoRoute(
          name: AppRoutes.addProduct,
          path: AppRoutes.addProductPath,
          builder: (context, state) => FormProductPage(),
        ),
        GoRoute(
          name: AppRoutes.editProduct,
          path: AppRoutes.editProductPath,
          builder: (context, state) {
            final id = state.pathParameters['id'];
            return FormProductPage(productId: id);
          },
        ),
      ],
    ),
    GoRoute(
      name: AppRoutes.cartName,
      path: AppRoutes.cartPath,
      builder: (context, state) => const CartPage(),
    ),
    GoRoute(
      name: AppRoutes.registerName,
      path: AppRoutes.registerPath,
      builder: (context, state) {
        return RegisterPage(); // Placeholder
      },
    ),
    GoRoute(
      name: AppRoutes.loginName,
      path: AppRoutes.loginPath,
      builder: (context, state) {
        return LoginPage(); // Placeholder
      }
    ),
    GoRoute(
      name: AppRoutes.checkoutName,
      path: AppRoutes.checkoutPath,
      builder: (context, state) => const CheckoutPage(), // Placeholder
    )
  ],
);

// Ini Yang Dikumpulkan

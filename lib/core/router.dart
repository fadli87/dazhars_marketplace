import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/catalog/screens/home_screen.dart';
import '../features/cart/screens/cart_screen.dart';

// Konfigurasi GoRouter global
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  // Menambahkan log untuk memudahkan debug di terminal
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/cart',
      name: 'cart',
      builder: (context, state) => const CartScreen(),
    ),
  ],
  // TODO: Nanti kita tambahkan redirect logic di sini menggunakan Riverpod 
  // (misal: kalau belum login tapi buka /cart, otomatis lempar ke /login)
);
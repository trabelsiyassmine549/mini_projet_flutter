import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:projet_app/core/router/routes.dart';
import 'package:projet_app/features/auth/presentation/screens/home_screen.dart';
import 'package:projet_app/features/auth/presentation/screens/login_screen.dart';
import 'package:projet_app/features/auth/presentation/screens/register_screen.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  late final GoRouter router = GoRouter(
    debugLogDiagnostics: true,
    initialLocation: AppRoutes.home,
    routes: <GoRoute>[
      GoRoute(
        path: AppRoutes.home,
        name: 'home',
        builder: (context, state) => const HomeScreen(), // Use HomeScreen
      ),
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
    ],
  );
}
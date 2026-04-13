import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_project/features/auth/auth_screen.dart';

class AppRouter {
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String home = '/home';

  static final GoRouter router = GoRouter(
    initialLocation: login,
    routes: [
      GoRoute(
        path: login,
        name: 'login',
        builder: (context, state) => const AuthScreen(),
      ),
      // Add more routes as you create screens
      // GoRoute(
      //   path: signup,
      //   name: 'signup',
      //   builder: (context, state) => const SignUpScreen(),
      // ),
      // GoRoute(
      //   path: forgotPassword,
      //   name: 'forgot-password',
      //   builder: (context, state) => const ForgotPasswordScreen(),
      // ),
      // GoRoute(
      //   path: home,
      //   name: 'home',
      //   builder: (context, state) => const HomeScreen(),
      // ),
    ],
  );
}

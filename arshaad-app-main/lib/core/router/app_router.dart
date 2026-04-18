import 'package:go_router/go_router.dart';
import 'package:my_project/features/auth/auth_screen.dart';
import 'package:my_project/features/get_started/get_started_screen.dart';

class AppRouter {
  static const String getStarted = '/get-started';
  static const String authentication = '/auth';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String home = '/home';

  static final GoRouter router = GoRouter(
    initialLocation: getStarted,
    routes: [
      GoRoute(
        path: authentication,
        name: 'auth',
        builder: (context, state) => const AuthScreen(),
      ),
      // Add more routes as you create screens
      GoRoute(
        path: getStarted,
        name: 'get-started',
        builder: (context, state) => const GetStartedScreen(),
      ),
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

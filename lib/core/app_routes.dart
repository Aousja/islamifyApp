import 'package:flutter/material.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/signup_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/player_screen.dart';
import '../models/audio_item.dart';


class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String player = '/player'; // ✅ add player route

  // Simple routes without arguments
  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    login: (context) => const LoginScreen(),
    signup: (context) => const SignupScreen(),
    home: (context) => const HomeScreen(),
  };

  // Use this for routes with arguments
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case player:
        final args = settings.arguments as Map<String, dynamic>;
        final AudioItem item = args['item'];
        final List<AudioItem> queue = args['queue'];

        // ✅ Slide up when opening, slide down when closing
        return PageRouteBuilder(
          pageBuilder: (_, __, ___) => PlayerScreen(item: item, queue: queue),
          transitionDuration: const Duration(milliseconds: 300),
          reverseTransitionDuration: const Duration(milliseconds: 300),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final slideUp = Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeOut,
            ));

            final slideDown = Tween<Offset>(
              begin: Offset.zero,
              end: const Offset(0, 1),
            ).animate(CurvedAnimation(
              parent: secondaryAnimation,
              curve: Curves.easeIn,
            ));

            return SlideTransition(
              position: slideUp,
              child: SlideTransition(
                position: slideDown,
                child: child,
              ),
            );
          },
        );

      default:
        return null;
    }
  }
}

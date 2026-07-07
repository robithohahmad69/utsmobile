import 'package:flutter/material.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/main_screen.dart';
import '../screens/ticket/ticket_detail_screen.dart';
import '../screens/ticket/create_ticket_screen.dart';
import '../screens/admin/admin_settings_screen.dart';
import '../screens/admin/create_user_screen.dart';
import '../screens/admin/edit_user_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String main = '/main'; // Main screen dengan bottom nav
  static const String ticketDetail = '/ticket-detail';
  static const String createTicket = '/create-ticket';
  static const String adminSettings = '/admin-settings';
  static const String createUser = '/create-user';
  static const String editUser = '/edit-user';
}

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );

      case AppRoutes.login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
          settings: settings,
        );

      case AppRoutes.register:
        return MaterialPageRoute(
          builder: (_) => const RegisterScreen(),
          settings: settings,
        );

      case AppRoutes.main:
        final args = settings.arguments as Map<String, dynamic>?;
        final initialIndex = args?['initialIndex'] as int? ?? 0;
        return MaterialPageRoute(
          builder: (_) => MainScreen(initialIndex: initialIndex),
          settings: settings,
        );

      case AppRoutes.ticketDetail:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => TicketDetailScreen(
            ticketId: args?['ticketId'] ?? '',
          ),
          settings: settings,
        );

      case AppRoutes.createTicket:
        return MaterialPageRoute(
          builder: (_) => const CreateTicketScreen(),
          settings: settings,
        );

      case AppRoutes.adminSettings:
        return MaterialPageRoute(
          builder: (_) => const AdminSettingsScreen(),
          settings: settings,
        );

      case AppRoutes.createUser:
        return MaterialPageRoute(
          builder: (_) => const CreateUserScreen(),
          settings: settings,
        );

      case AppRoutes.editUser:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => EditUserScreen(
            userId: args?['userId'] ?? '',
          ),
          settings: settings,
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            backgroundColor: const Color(0xFF1E1E1E),
            body: Center(
              child: Text(
                'Route not found: ${settings.name}',
                style: TextStyle(color: Color(0xFFF0F0F0)),
              ),
            ),
          ),
        );
    }
  }

  // Navigation helper methods
  static void navigateToSplash(BuildContext context) {
    Navigator.pushReplacementNamed(context, AppRoutes.splash);
  }

  static void navigateToLogin(BuildContext context) {
    Navigator.pushReplacementNamed(context, AppRoutes.login);
  }

  static void navigateToRegister(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.register);
  }

  /// Navigate ke Main Screen dengan bottom navigation
  /// [initialIndex] adalah tab yang aktif saat pertama buka (0-3)
  static void navigateToMain(BuildContext context, {int initialIndex = 0}) {
    Navigator.pushReplacementNamed(
      context,
      AppRoutes.main,
      arguments: {'initialIndex': initialIndex},
    );
  }

  static void navigateToTicketDetail(BuildContext context, {required String ticketId}) {
    Navigator.pushNamed(
      context,
      AppRoutes.ticketDetail,
      arguments: {'ticketId': ticketId},
    );
  }

  static void navigateToCreateTicket(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.createTicket);
  }

  /// Navigate ke Admin Settings (hanya untuk admin)
  static void navigateToAdminSettings(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.adminSettings);
  }

  /// Navigate ke Create User (hanya untuk admin)
  static void navigateToCreateUser(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.createUser);
  }

  /// Navigate ke Edit User (hanya untuk admin)
  static void navigateToEditUser(BuildContext context, {required String userId}) {
    Navigator.pushNamed(
      context,
      AppRoutes.editUser,
      arguments: {'userId': userId},
    );
  }

  static void navigateBack(BuildContext context) {
    Navigator.pop(context);
  }
}

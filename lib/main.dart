import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/app_router.dart';
import 'core/app_theme.dart';
import 'providers/theme_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/ticket_provider.dart';
import 'providers/notification_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => TicketProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (_, themeProv, __) {
          return MaterialApp(
            title: 'E-Ticketing Helpdesk',
            debugShowCheckedModeBanner: false,
            // Gunakan neumorphic theme untuk light dan dark
            theme: AppTheme.neumorphicTheme,
            darkTheme: AppTheme.neumorphicTheme,
            themeMode: ThemeMode.dark, // Selalu gunakan dark theme (neumorphic)
            onGenerateRoute: AppRouter.generateRoute,
            initialRoute: AppRoutes.splash,
          );
        },
      ),
    );
  }
}

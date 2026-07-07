import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/app_router.dart';
import 'providers/theme_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/ticket_provider.dart';
import 'providers/notification_provider.dart';
import 'providers/admin_provider.dart';
import 'core/supabase_config.dart';
import 'core/theme/ios_minimalist_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseConfig.initialize();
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
        ChangeNotifierProvider(create: (_) => AdminProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (_, themeProv, __) {
          return MaterialApp(
            title: 'UTS Mobile - E-Ticketing Helpdesk',
            debugShowCheckedModeBanner: false,

            // iOS Minimalist Theme
            theme: IosMinimalistTheme.light,
            darkTheme: IosMinimalistTheme.dark,

            // Theme mode from provider
            themeMode: themeProv.themeMode,

            // Navigation
            onGenerateRoute: AppRouter.generateRoute,
            initialRoute: AppRoutes.splash,
          );
        },
      ),
    );
  }
}

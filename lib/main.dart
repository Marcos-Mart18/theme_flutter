import 'package:flutter/material.dart';
import 'package:theme/core/theme/app_theme.dart';
import 'package:theme/core/theme/theme_controller.dart';
import 'package:theme/features/home/home_page.dart';
import 'package:theme/features/auth/login_page.dart';
import 'package:theme/features/auth/register_page.dart';
import 'package:theme/features/config/config_page.dart';

void main() {
  runApp(const MyApp());
}

final ThemeController kThemeController = ThemeController();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ThemeControllerProvider(
      controller: kThemeController,
      child: AnimatedBuilder(
        animation: kThemeController,
        builder: (context, _) {
          return MaterialApp(
            title: 'Theme Demo',
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: kThemeController.mode,
            initialRoute: '/',
            routes: {
              '/': (_) => const HomePage(),
              '/login': (_) => const LoginPage(),
              '/register': (_) => const RegisterPage(),
              '/config': (_) => const ConfigPage(),
            },
          );
        },
      ),
    );
  }
}


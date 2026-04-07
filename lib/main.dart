import 'package:flutter/material.dart';
import 'package:islami_app/core/routes/app_routes.dart';
import 'package:islami_app/core/theme/theme_manager.dart';
import 'package:islami_app/modules/splash/pages/splash_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeManager.lightTheme(),
      initialRoute: SplashView.routeName, routes: AppRoutes.routes
    );
  }
}


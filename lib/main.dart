import 'package:flutter/material.dart';
import 'screens/main_navigation_screen.dart';

void main() {
  runApp(const RecipeRadarApp());
}

class RecipeRadarApp extends StatelessWidget {
  const RecipeRadarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RecipeRadar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE85D04),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFFAF7F2),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFE85D04),
          foregroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          elevation: 2,
          centerTitle: true,
        ),
      ),
      home: const MainNavigationScreen(),
    );
  }
}
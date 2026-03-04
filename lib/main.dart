import 'package:flutter/material.dart';
import 'dashboard_page.dart';

void main() {
  runApp(const NutritionDashboardApp());
}

class NutritionDashboardApp extends StatelessWidget {
  const NutritionDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NutriPro Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Georgia',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B4332),
          brightness: Brightness.light,
        ),
      ),
      home: DashboardHomePage(),
    );
  }
}
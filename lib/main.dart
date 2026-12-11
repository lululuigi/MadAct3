import 'package:flutter/material.dart';

import 'screens/dish_grid_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const KapampanganDishesApp());
}

/// Root of the Kapampangan dishes activity app.
class KapampanganDishesApp extends StatelessWidget {
  const KapampanganDishesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kapampangan Dishes',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: const DishGridScreen(),
    );
  }
}

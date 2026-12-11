import 'package:flutter/material.dart';

import 'screens/dish_grid_screen.dart';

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
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF9C3D22)),
      ),
      home: const DishGridScreen(),
    );
  }
}

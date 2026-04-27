import 'package:flutter/material.dart';
import 'screens/api_test_screen.dart';

// Point d'entree de l'application.
// On lance simplement notre ecran de test API.
void main() {
  runApp(const HealthNorthApp());
}

// Widget principal de l'application.
// Pour cette premiere etape, on affiche uniquement l'ecran ApiTestScreen.
class HealthNorthApp extends StatelessWidget {
  const HealthNorthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Health NORTH',
      debugShowCheckedModeBanner: false,
      home: const ApiTestScreen(),
    );
  }
}

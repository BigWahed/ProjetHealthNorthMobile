import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

// Point d'entree de l'application.
// On lance maintenant l'ecran de connexion.
void main() {
  runApp(const HealthNorthApp());
}

// Widget principal de l'application.
// Pour cette etape, l'ecran principal est LoginScreen.
class HealthNorthApp extends StatelessWidget {
  const HealthNorthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Health NORTH',
      debugShowCheckedModeBanner: false,
      home: const LoginScreen(),
    );
  }
}

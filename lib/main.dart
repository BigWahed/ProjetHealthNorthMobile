import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const HealthNorthApp());
}

class HealthNorthApp extends StatelessWidget {
  const HealthNorthApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color medicalBlue = Color(0xFF1565C0);
    const Color lightBlue = Color(0xFFE3F2FD);

    return MaterialApp(
      title: 'Health NORTH',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: medicalBlue,
          primary: medicalBlue,
          secondary: lightBlue,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F8FC),
        appBarTheme: const AppBarTheme(
          backgroundColor: medicalBlue,
          foregroundColor: Colors.white,
          centerTitle: false,
          elevation: 1,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: medicalBlue,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

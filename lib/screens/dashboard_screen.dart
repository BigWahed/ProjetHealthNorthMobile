import 'package:flutter/material.dart';
import '../models/patient.dart';
import 'login_screen.dart';

// Ecran simple affiche apres connexion reussie.
// On montre un message de bienvenue et des cartes de menu.
class DashboardScreen extends StatelessWidget {
  final Patient patient;

  const DashboardScreen({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Bienvenue ${patient.prenom} ${patient.nom}'),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: const <Widget>[
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('Mon dossier patient'),
                    ),
                  ),
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('Mes reservations'),
                    ),
                  ),
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('Mes options'),
                    ),
                  ),
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('Mes alarmes medicaments'),
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {
                // Retour au login et suppression de l'ecran courant.
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) => const LoginScreen(),
                  ),
                );
              },
              child: const Text('Se deconnecter'),
            ),
          ],
        ),
      ),
    );
  }
}

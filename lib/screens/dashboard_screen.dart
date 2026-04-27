import 'package:flutter/material.dart';
import '../models/patient.dart';
import 'alarmes_screen.dart';
import 'dossier_screen.dart';
import 'login_screen.dart';
import 'options_screen.dart';
import 'reservations_screen.dart';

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
                children: <Widget>[
                  InkWell(
                    onTap: () {
                      // Navigation vers la page "Mon dossier patient".
                      // On transmet l'objet patient recu au login.
                      // Son id sera utilise pour l'appel API mobile.
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) =>
                              DossierScreen(patient: patient),
                        ),
                      );
                    },
                    child: const Card(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Text('Mon dossier patient'),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      // Navigation vers la page "Mes reservations".
                      // On transmet le patient pour reutiliser patient.id.
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) =>
                              ReservationsScreen(patient: patient),
                        ),
                      );
                    },
                    child: const Card(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Text('Mes reservations'),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      // Navigation vers la page "Mes options".
                      // On transmet le patient pour reutiliser patient.id.
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) =>
                              OptionsScreen(patient: patient),
                        ),
                      );
                    },
                    child: const Card(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Text('Mes options'),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      // Navigation vers la page "Mes alarmes medicaments".
                      // On transmet le patient pour reutiliser patient.id.
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) =>
                              AlarmesScreen(patient: patient),
                        ),
                      );
                    },
                    child: const Card(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Text('Mes alarmes medicaments'),
                      ),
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

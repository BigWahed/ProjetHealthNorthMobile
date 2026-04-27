import 'package:flutter/material.dart';
import '../models/patient.dart';
import '../widgets/dashboard_menu_card.dart';
import 'alarmes_screen.dart';
import 'dossier_screen.dart';
import 'login_screen.dart';
import 'options_screen.dart';
import 'reservations_screen.dart';

// Dashboard patient:
// ecran central qui propose les 4 menus principaux de l'application.
class DashboardScreen extends StatelessWidget {
  final Patient patient;

  const DashboardScreen({super.key, required this.patient});

  // En-tete principal du dashboard (identite visuelle simple).
  Widget _buildHeader() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Image.asset('assets/images/logohealthnorth.png', height: 44),
                const SizedBox(width: 10),
                const Icon(Icons.local_hospital, size: 24),
                const SizedBox(width: 8),
                const Text(
                  'Health NORTH',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'Bienvenue ${patient.prenom} ${patient.nom}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              'Espace patient',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: <Widget>[
            _buildHeader(),
            const SizedBox(height: 12),
            Expanded(
              child: ListView(
                children: <Widget>[
                  DashboardMenuCard(
                    icon: Icons.folder_shared_outlined,
                    title: 'Mon dossier patient',
                    subtitle: 'Consulter mes informations personnelles',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) =>
                              DossierScreen(patient: patient),
                        ),
                      );
                    },
                  ),
                  DashboardMenuCard(
                    icon: Icons.event_note_outlined,
                    title: 'Mes reservations',
                    subtitle: 'Voir mes rendez-vous',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) =>
                              ReservationsScreen(patient: patient),
                        ),
                      );
                    },
                  ),
                  DashboardMenuCard(
                    icon: Icons.tune_outlined,
                    title: 'Mes options',
                    subtitle: 'Consulter mes options patient',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) =>
                              OptionsScreen(patient: patient),
                        ),
                      );
                    },
                  ),
                  DashboardMenuCard(
                    icon: Icons.medication_outlined,
                    title: 'Mes alarmes medicaments',
                    subtitle: 'Voir mes rappels de prise',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) =>
                              AlarmesScreen(patient: patient),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Deconnexion: retour ecran login.
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute<void>(
                      builder: (BuildContext context) => const LoginScreen(),
                    ),
                  );
                },
                child: const Text('Se deconnecter'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

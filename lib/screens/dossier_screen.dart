import 'package:flutter/material.dart';
import '../models/patient.dart';
import '../services/api_service.dart';

// Ecran "Mon dossier patient".
// Au chargement de la page, on appelle l'API puis on affiche les informations.
class DossierScreen extends StatefulWidget {
  // Patient recu depuis le login/dashboard.
  // On reutilise son id pour appeler la route mobile dossier.
  final Patient patient;

  const DossierScreen({super.key, required this.patient});

  @override
  State<DossierScreen> createState() => _DossierScreenState();
}

class _DossierScreenState extends State<DossierScreen> {
  final ApiService _apiService = ApiService();

  bool _isLoading = true;
  String _errorMessage = '';
  Patient? _patient;

  @override
  void initState() {
    super.initState();
    _loadDossier();
  }

  // Charge les donnees du dossier patient depuis l'API.
  Future<void> _loadDossier() async {
    try {
      // Ici, on utilise l'id issu de la reponse /api/login.
      final Patient patient = await _apiService.getPatientDossier(
        widget.patient.id,
      );
      setState(() {
        _patient = patient;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  // Petite methode utilitaire pour creer une card lisible.
  Widget _buildInfoCard(String titre, String valeur, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(icon),
            const Padding(padding: EdgeInsets.only(top: 6)),
            Text(titre),
            const Padding(padding: EdgeInsets.only(top: 4)),
            Text(valeur.isEmpty ? '-' : valeur),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mon dossier patient')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _errorMessage.isNotEmpty
            ? ListView(
                children: <Widget>[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text(_errorMessage),
                    ),
                  ),
                ],
              )
            : ListView(
                children: <Widget>[
                  _buildInfoCard(
                    'Nom',
                    _patient?.nom ?? '',
                    Icons.badge_outlined,
                  ),
                  _buildInfoCard(
                    'Prenom',
                    _patient?.prenom ?? '',
                    Icons.person_outline,
                  ),
                  _buildInfoCard(
                    'Email',
                    _patient?.email ?? '',
                    Icons.email_outlined,
                  ),
                  _buildInfoCard(
                    'Telephone',
                    _patient?.telephone ?? '',
                    Icons.phone_outlined,
                  ),
                  _buildInfoCard(
                    'Adresse',
                    _patient?.adresse ?? '',
                    Icons.home_outlined,
                  ),
                  _buildInfoCard(
                    'Date de naissance',
                    _patient?.dateNaissance ?? '',
                    Icons.calendar_month_outlined,
                  ),
                  _buildInfoCard(
                    'Numero de securite sociale',
                    _patient?.numeroSecuriteSociale ?? '',
                    Icons.verified_user_outlined,
                  ),
                  _buildInfoCard(
                    'Personne a contacter',
                    _patient?.personneContact ?? '',
                    Icons.contact_phone_outlined,
                  ),
                  _buildInfoCard(
                    'Telephone personne a contacter',
                    _patient?.telephonePersonneContact ?? '',
                    Icons.call_outlined,
                  ),
                  _buildInfoCard(
                    'Medecin traitant',
                    _patient?.medecinTraitant ?? '',
                    Icons.local_hospital_outlined,
                  ),
                ],
              ),
      ),
    );
  }
}

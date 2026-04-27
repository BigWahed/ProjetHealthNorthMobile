import 'package:flutter/material.dart';
import '../models/alarme_medicament.dart';
import '../models/patient.dart';
import '../services/api_service.dart';

// Ecran "Mes alarmes medicaments".
// On charge les donnees avec l'id du patient recu apres login.
class AlarmesScreen extends StatefulWidget {
  final Patient patient;

  const AlarmesScreen({super.key, required this.patient});

  @override
  State<AlarmesScreen> createState() => _AlarmesScreenState();
}

class _AlarmesScreenState extends State<AlarmesScreen> {
  final ApiService _apiService = ApiService();

  bool _isLoading = true;
  String _errorMessage = '';
  List<AlarmeMedicament> _alarmes = <AlarmeMedicament>[];

  @override
  void initState() {
    super.initState();
    _loadAlarmes();
  }

  // Charge les alarmes depuis l'API mobile.
  Future<void> _loadAlarmes() async {
    try {
      final List<AlarmeMedicament> data = await _apiService
          .getAlarmesMedicaments(widget.patient.id);
      setState(() {
        _alarmes = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  // Card simple pour afficher une alarme medicament.
  Widget _buildAlarmeCard(AlarmeMedicament alarme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Medicament: ${alarme.medicament}'),
            Text('Posologie: ${alarme.posologie}'),
            Text('Frequence: ${alarme.frequence}'),
            Text('Moment de prise: ${alarme.momentPrise}'),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes alarmes medicaments')),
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
            : _alarmes.isEmpty
            ? ListView(
                children: const <Widget>[
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: Text('Aucune alarme de medicament trouvee.'),
                    ),
                  ),
                ],
              )
            : ListView(
                children: _alarmes
                    .map((AlarmeMedicament alarme) => _buildAlarmeCard(alarme))
                    .toList(),
              ),
      ),
    );
  }
}

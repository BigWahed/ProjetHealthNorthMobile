import 'package:flutter/material.dart';
import '../models/alarme_medicament.dart';
import '../models/patient.dart';
import '../services/api_service.dart';

// Ecran "Mes alarmes medicaments":
// liste des rappels de prise renvoyes par l'API pour le patient connecte.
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

  Widget _buildAlarmeCard(AlarmeMedicament alarme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Alarme medicament',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text('Medicament: ${alarme.medicament}'),
            Text('Posologie: ${alarme.posologie}'),
            Text('Frequence: ${alarme.frequence}'),
            Text('Moment de prise: ${alarme.momentPrise}'),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageCard(String message, {Color? color}) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(message, style: TextStyle(color: color)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Health NORTH - Alarmes medicaments')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _errorMessage.isNotEmpty
            ? ListView(
                children: <Widget>[
                  _buildMessageCard(_errorMessage, color: Colors.red),
                ],
              )
            : _alarmes.isEmpty
            ? ListView(
                children: <Widget>[
                  _buildMessageCard('Aucune alarme de medicament trouvee.'),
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

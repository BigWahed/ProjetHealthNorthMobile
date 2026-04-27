import 'package:flutter/material.dart';
import '../models/option_patient.dart';
import '../models/patient.dart';
import '../services/api_service.dart';

// Ecran "Mes options":
// on affiche les options renvoyees par l'API pour le patient connecte.
class OptionsScreen extends StatefulWidget {
  final Patient patient;

  const OptionsScreen({super.key, required this.patient});

  @override
  State<OptionsScreen> createState() => _OptionsScreenState();
}

class _OptionsScreenState extends State<OptionsScreen> {
  final ApiService _apiService = ApiService();

  bool _isLoading = true;
  String _errorMessage = '';
  List<OptionPatient> _options = <OptionPatient>[];

  @override
  void initState() {
    super.initState();
    _loadOptions();
  }

  Future<void> _loadOptions() async {
    try {
      final List<OptionPatient> data = await _apiService.getOptions(
        widget.patient.id,
      );
      setState(() {
        _options = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  Widget _buildOptionCard(OptionPatient option) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Option',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text('Libelle: ${option.libelle}'),
            Text('Description: ${option.description}'),
            Text('Statut: ${option.statut}'),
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
      appBar: AppBar(title: const Text('Health NORTH - Mes options')),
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
            : _options.isEmpty
            ? ListView(
                children: <Widget>[_buildMessageCard('Aucune option trouvee.')],
              )
            : ListView(
                children: _options
                    .map((OptionPatient option) => _buildOptionCard(option))
                    .toList(),
              ),
      ),
    );
  }
}

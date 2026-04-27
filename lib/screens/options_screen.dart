import 'package:flutter/material.dart';
import '../models/option_patient.dart';
import '../models/patient.dart';
import '../services/api_service.dart';

// Ecran "Mes options".
// On charge les options du patient via son id recu apres login.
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

  // Charge les options du patient depuis l'API mobile.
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

  // Card simple pour afficher une option.
  Widget _buildOptionCard(OptionPatient option) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Libelle: ${option.libelle}'),
            Text('Description: ${option.description}'),
            Text('Statut: ${option.statut}'),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes options')),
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
            : _options.isEmpty
            ? ListView(
                children: const <Widget>[
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: Text('Aucune option trouvee.'),
                    ),
                  ),
                ],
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

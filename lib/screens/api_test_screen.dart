import 'package:flutter/material.dart';
import '../models/etablissement.dart';
import '../services/api_service.dart';

// Ecran simple pour tester la communication Flutter -> API Symfony.
class ApiTestScreen extends StatefulWidget {
  const ApiTestScreen({super.key});

  @override
  State<ApiTestScreen> createState() => _ApiTestScreenState();
}

class _ApiTestScreenState extends State<ApiTestScreen> {
  final ApiService _apiService = ApiService();

  // Liste des etablissements recuperee depuis l'API.
  List<Etablissement> _etablissements = <Etablissement>[];

  // Variables d'etat pour l'interface.
  bool _isLoading = false;
  String _errorMessage = '';

  // Methode appelee quand on clique sur "Tester l'API".
  Future<void> _testerApi() async {
    // setState permet de mettre a jour l'ecran.
    setState(() {
      _isLoading = true;
      _errorMessage = '';
      _etablissements = <Etablissement>[];
    });

    try {
      final List<Etablissement> result = await _apiService.getEtablissements();

      setState(() {
        _etablissements = result;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Health NORTH - Test API')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: <Widget>[
            ElevatedButton(
              onPressed: _isLoading ? null : _testerApi,
              child: const Text('Tester l\'API'),
            ),
            const SizedBox(height: 16),
            if (_isLoading) const Text('Chargement...'),
            if (_errorMessage.isNotEmpty)
              Text(_errorMessage, style: const TextStyle(color: Colors.red)),
            if (!_isLoading && _errorMessage.isEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: _etablissements.length,
                  itemBuilder: (BuildContext context, int index) {
                    final Etablissement e = _etablissements[index];

                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text('ID: ${e.id}'),
                            Text('Nom: ${e.nom}'),
                            Text('Type: ${e.type}'),
                            Text('Adresse: ${e.adresse}'),
                            Text('Ville: ${e.ville}'),
                            Text('Code postal: ${e.codePostal}'),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

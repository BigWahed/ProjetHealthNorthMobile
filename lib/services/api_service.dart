import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/etablissement.dart';

// Service tres simple qui centralise les appels HTTP.
class ApiService {
  // URL de base de l'API Symfony depuis l'emulateur Android.
  static const String baseUrl = 'http://10.0.2.2:8000';

  // Appelle GET /api/etablissements et renvoie une liste d'objets Etablissement.
  Future<List<Etablissement>> getEtablissements() async {
    final Uri url = Uri.parse('$baseUrl/api/etablissements');

    try {
      final http.Response response = await http.get(url);

      // Si le serveur repond "200 OK", on lit le JSON.
      if (response.statusCode == 200) {
        final dynamic decodedBody = jsonDecode(response.body);

        // On s'attend a recevoir une liste JSON.
        if (decodedBody is List) {
          return decodedBody
              .map(
                (dynamic item) =>
                    Etablissement.fromJson(item as Map<String, dynamic>),
              )
              .toList();
        } else {
          throw Exception('Format JSON inattendu: une liste est attendue.');
        }
      } else {
        throw Exception(
          'Erreur serveur (${response.statusCode}). Verifie l\'API Symfony.',
        );
      }
    } catch (e) {
      // Erreur reseau, API eteinte, probleme JSON, etc.
      throw Exception('Impossible de charger les etablissements: $e');
    }
  }
}

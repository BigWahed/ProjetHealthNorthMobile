import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/alarme_medicament.dart';
import '../models/etablissement.dart';
import '../models/option_patient.dart';
import '../models/patient.dart';
import '../models/reservation.dart';

class ApiService {
  // L'application mobile consomme maintenant l'API Symfony dediee (port 8001).
  static const String baseUrl = 'http://10.0.2.2:8001';

  Future<List<Etablissement>> getEtablissements() async {
    final Uri url = Uri.parse('$baseUrl/api/etablissements');

    try {
      final http.Response response = await http.get(url);

      if (response.statusCode == 200) {
        final dynamic decodedBody = jsonDecode(response.body);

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
      throw Exception('Impossible de charger les etablissements: $e');
    }
  }

  Future<Patient> login(String email, String password) async {
    final Uri url = Uri.parse('$baseUrl/api/login');

    try {
      final http.Response response = await http.post(
        url,
        headers: <String, String>{'Content-Type': 'application/json'},
        body: jsonEncode(<String, String>{
          'email': email,
          'password': password,
        }),
      );

      final dynamic decodedBody = jsonDecode(response.body);

      if (decodedBody is! Map<String, dynamic>) {
        throw Exception('Reponse API invalide.');
      }

      final bool success = decodedBody['success'] == true;

      if (response.statusCode == 200 && success) {
        final dynamic userJson = decodedBody['user'];
        if (userJson is Map<String, dynamic>) {
          return Patient.fromJson(userJson);
        } else {
          throw Exception('Utilisateur introuvable dans la reponse API.');
        }
      }

      final String apiMessage =
          decodedBody['message']?.toString() ?? 'Identifiants incorrects.';
      throw Exception(apiMessage);
    } catch (e) {
      throw Exception('Connexion impossible: $e');
    }
  }

  Future<Patient> getPatientDossier(int patientId) async {
    final Uri url = Uri.parse('$baseUrl/api/mobile/patient/$patientId/dossier');

    try {
      final http.Response response = await http.get(url);
      final dynamic decodedBody = jsonDecode(response.body);

      if (decodedBody is! Map<String, dynamic>) {
        throw Exception('Reponse API invalide.');
      }

      if (response.statusCode != 200) {
        final String apiMessage =
            decodedBody['message']?.toString() ??
            'Impossible de recuperer le dossier patient.';
        throw Exception(apiMessage);
      }

      if (decodedBody['success'] == true && decodedBody['patient'] is Map) {
        return Patient.fromJson(decodedBody['patient'] as Map<String, dynamic>);
      }

      if (decodedBody['success'] == true && decodedBody['user'] is Map) {
        return Patient.fromJson(decodedBody['user'] as Map<String, dynamic>);
      }

      if (decodedBody['id'] != null || decodedBody['email'] != null) {
        return Patient.fromJson(decodedBody);
      }

      throw Exception('Format de dossier patient non reconnu.');
    } catch (e) {
      throw Exception('Erreur lors du chargement du dossier patient: $e');
    }
  }

  Future<List<Reservation>> getReservations(int patientId) async {
    final Uri url = Uri.parse(
      '$baseUrl/api/mobile/patient/$patientId/rendez-vous',
    );

    try {
      final http.Response response = await http.get(url);
      final dynamic decodedBody = jsonDecode(response.body);

      if (response.statusCode != 200) {
        if (decodedBody is Map<String, dynamic>) {
          final String apiMessage =
              decodedBody['message']?.toString() ??
              'Impossible de recuperer les reservations.';
          throw Exception(apiMessage);
        }
        throw Exception('Erreur serveur (${response.statusCode}).');
      }

      if (decodedBody is List) {
        return decodedBody
            .map(
              (dynamic item) =>
                  Reservation.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      }

      if (decodedBody is Map<String, dynamic>) {
        final dynamic listData =
            decodedBody['reservations'] ?? decodedBody['rendezVous'];
        if (listData is List) {
          return listData
              .map(
                (dynamic item) =>
                    Reservation.fromJson(item as Map<String, dynamic>),
              )
              .toList();
        }
      }

      throw Exception('Format de reservations non reconnu.');
    } catch (e) {
      throw Exception('Erreur lors du chargement des reservations: $e');
    }
  }

  Future<List<OptionPatient>> getOptions(int patientId) async {
    final Uri url = Uri.parse('$baseUrl/api/mobile/patient/$patientId/options');

    try {
      final http.Response response = await http.get(url);
      final dynamic decodedBody = jsonDecode(response.body);

      if (response.statusCode != 200) {
        if (decodedBody is Map<String, dynamic>) {
          final String apiMessage =
              decodedBody['message']?.toString() ??
              'Impossible de recuperer les options.';
          throw Exception(apiMessage);
        }
        throw Exception('Erreur serveur (${response.statusCode}).');
      }

      if (decodedBody is List) {
        return decodedBody
            .map(
              (dynamic item) =>
                  OptionPatient.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      }

      if (decodedBody is Map<String, dynamic> &&
          decodedBody['options'] is List) {
        final List<dynamic> optionsJson =
            decodedBody['options'] as List<dynamic>;
        return optionsJson
            .map(
              (dynamic item) =>
                  OptionPatient.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      }

      throw Exception('Format d options non reconnu.');
    } catch (e) {
      throw Exception('Erreur lors du chargement des options: $e');
    }
  }

  Future<List<AlarmeMedicament>> getAlarmesMedicaments(int patientId) async {
    final Uri url = Uri.parse(
      '$baseUrl/api/mobile/patient/$patientId/alarmes-medicaments',
    );

    try {
      final http.Response response = await http.get(url);
      final dynamic decodedBody = jsonDecode(response.body);

      if (response.statusCode != 200) {
        if (decodedBody is Map<String, dynamic>) {
          final String apiMessage =
              decodedBody['message']?.toString() ??
              'Impossible de recuperer les alarmes medicaments.';
          throw Exception(apiMessage);
        }
        throw Exception('Erreur serveur (${response.statusCode}).');
      }

      if (decodedBody is List) {
        return decodedBody
            .map(
              (dynamic item) =>
                  AlarmeMedicament.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      }

      if (decodedBody is Map<String, dynamic>) {
        final dynamic listData =
            decodedBody['alarmesMedicaments'] ?? decodedBody['alarmes'];
        if (listData is List) {
          return listData
              .map(
                (dynamic item) =>
                    AlarmeMedicament.fromJson(item as Map<String, dynamic>),
              )
              .toList();
        }
      }

      throw Exception('Format d alarmes medicaments non reconnu.');
    } catch (e) {
      throw Exception('Erreur lors du chargement des alarmes medicaments: $e');
    }
  }
}

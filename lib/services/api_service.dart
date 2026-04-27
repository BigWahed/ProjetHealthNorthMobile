import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/alarme_medicament.dart';
import '../models/etablissement.dart';
import '../models/option_patient.dart';
import '../models/patient.dart';
import '../models/reservation.dart';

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

  // Methode de connexion:
  // envoie email + password a l'API Symfony
  // et retourne un objet Patient si la connexion reussit.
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

      // On attend un objet JSON.
      if (decodedBody is! Map<String, dynamic>) {
        throw Exception('Reponse API invalide.');
      }

      final bool success = decodedBody['success'] == true;

      // Cas de succes: on transforme "user" en objet Patient.
      if (response.statusCode == 200 && success) {
        final dynamic userJson = decodedBody['user'];
        if (userJson is Map<String, dynamic>) {
          return Patient.fromJson(userJson);
        } else {
          throw Exception('Utilisateur introuvable dans la reponse API.');
        }
      }

      // Cas d'echec: on essaie de lire un message d'erreur du backend.
      final String apiMessage =
          decodedBody['message']?.toString() ?? 'Identifiants incorrects.';
      throw Exception(apiMessage);
    } catch (e) {
      throw Exception('Connexion impossible: $e');
    }
  }

  // Recupere le dossier patient depuis l'API Symfony mobile.
  // IMPORTANT:
  // l'id du patient vient de la reponse du login (/api/login).
  // Ensuite, on appelle la route mobile:
  // GET /api/mobile/patient/{id}/dossier
  Future<Patient> getPatientDossier(int patientId) async {
    final Uri url = Uri.parse('$baseUrl/api/mobile/patient/$patientId/dossier');

    try {
      final http.Response response = await http.get(url);
      final dynamic decodedBody = jsonDecode(response.body);

      // On attend une reponse JSON objet.
      if (decodedBody is! Map<String, dynamic>) {
        throw Exception('Reponse API invalide.');
      }

      if (response.statusCode != 200) {
        final String apiMessage =
            decodedBody['message']?.toString() ??
            'Impossible de recuperer le dossier patient.';
        throw Exception(apiMessage);
      }

      // Cas 1 (frequent): { "success": true, "patient": { ... } }
      if (decodedBody['success'] == true && decodedBody['patient'] is Map) {
        return Patient.fromJson(decodedBody['patient'] as Map<String, dynamic>);
      }

      // Cas 2 possible: { "success": true, "user": { ... } }
      if (decodedBody['success'] == true && decodedBody['user'] is Map) {
        return Patient.fromJson(decodedBody['user'] as Map<String, dynamic>);
      }

      // Cas 3 possible: l'objet patient est directement a la racine.
      if (decodedBody['id'] != null || decodedBody['email'] != null) {
        return Patient.fromJson(decodedBody);
      }

      throw Exception('Format de dossier patient non reconnu.');
    } catch (e) {
      throw Exception('Erreur lors du chargement du dossier patient: $e');
    }
  }

  // Recupere les reservations (rendez-vous) du patient.
  // IMPORTANT:
  // l'id du patient vient de la reponse du login (/api/login).
  // Route utilisee:
  // GET /api/mobile/patient/{id}/rendez-vous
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

      // Cas 1: la reponse est directement une liste JSON.
      if (decodedBody is List) {
        return decodedBody
            .map(
              (dynamic item) =>
                  Reservation.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      }

      // Cas 2: la liste est dans une cle "reservations" ou "rendezVous".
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

  // Recupere les options du patient.
  // IMPORTANT:
  // l'id du patient vient de la reponse du login (/api/login).
  // Route utilisee:
  // GET /api/mobile/patient/{id}/options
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

      // Cas 1: la reponse est directement une liste JSON.
      if (decodedBody is List) {
        return decodedBody
            .map(
              (dynamic item) =>
                  OptionPatient.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      }

      // Cas 2: la liste est dans une cle "options".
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

  // Recupere les alarmes de medicaments du patient.
  // IMPORTANT:
  // l'id du patient vient de la reponse du login (/api/login).
  // Route utilisee:
  // GET /api/mobile/patient/{id}/alarmes-medicaments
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

      // Cas 1: la reponse est directement une liste JSON.
      if (decodedBody is List) {
        return decodedBody
            .map(
              (dynamic item) =>
                  AlarmeMedicament.fromJson(item as Map<String, dynamic>),
            )
            .toList();
      }

      // Cas 2: la liste est dans une cle "alarmesMedicaments" ou "alarmes".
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

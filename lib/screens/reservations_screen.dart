import 'package:flutter/material.dart';
import '../models/patient.dart';
import '../models/reservation.dart';
import '../services/api_service.dart';

// Ecran "Mes reservations".
// On charge les rendez-vous du patient avec son id recu apres login.
class ReservationsScreen extends StatefulWidget {
  final Patient patient;

  const ReservationsScreen({super.key, required this.patient});

  @override
  State<ReservationsScreen> createState() => _ReservationsScreenState();
}

class _ReservationsScreenState extends State<ReservationsScreen> {
  final ApiService _apiService = ApiService();

  bool _isLoading = true;
  String _errorMessage = '';
  List<Reservation> _reservations = <Reservation>[];

  @override
  void initState() {
    super.initState();
    _loadReservations();
  }

  // Charge les reservations depuis l'API mobile Symfony.
  Future<void> _loadReservations() async {
    try {
      final List<Reservation> data = await _apiService.getReservations(
        widget.patient.id,
      );
      setState(() {
        _reservations = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  // Card simple pour afficher une reservation.
  Widget _buildReservationCard(Reservation reservation) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Date et heure: ${reservation.dateHeure}'),
            Text('Etablissement: ${reservation.etablissement}'),
            Text('Type d intervention: ${reservation.typeIntervention}'),
            Text('Professionnel: ${reservation.professionnel}'),
            Text('Statut: ${reservation.statut}'),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes reservations')),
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
            : _reservations.isEmpty
            ? ListView(
                children: const <Widget>[
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: Text('Aucune reservation trouvee.'),
                    ),
                  ),
                ],
              )
            : ListView(
                children: _reservations
                    .map((Reservation r) => _buildReservationCard(r))
                    .toList(),
              ),
      ),
    );
  }
}

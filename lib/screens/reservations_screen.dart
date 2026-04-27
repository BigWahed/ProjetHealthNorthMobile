import 'package:flutter/material.dart';
import '../models/patient.dart';
import '../models/reservation.dart';
import '../services/api_service.dart';

// Ecran "Mes reservations":
// on recupere les rendez-vous du patient et on les affiche de facon lisible.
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

  Widget _buildReservationCard(Reservation reservation) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Reservation',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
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
      appBar: AppBar(title: const Text('Health NORTH - Mes reservations')),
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
            : _reservations.isEmpty
            ? ListView(
                children: <Widget>[
                  _buildMessageCard('Aucune reservation trouvee.'),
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

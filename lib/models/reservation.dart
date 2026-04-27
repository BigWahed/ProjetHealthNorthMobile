class Reservation {
  final int id;
  final String dateHeure;
  final String statut;
  final String etablissement;
  final String typeIntervention;
  final String professionnel;

  Reservation({
    required this.id,
    required this.dateHeure,
    required this.statut,
    required this.etablissement,
    required this.typeIntervention,
    required this.professionnel,
  });

  factory Reservation.fromJson(Map<String, dynamic> json) {
    return Reservation(
      id: json['id'] ?? 0,
      dateHeure: json['dateHeure'] ?? json['date_heure'] ?? '',
      statut: json['statut'] ?? '',
      etablissement: json['etablissement'] ?? '',
      typeIntervention:
          json['typeIntervention'] ?? json['type_intervention'] ?? '',
      professionnel: json['professionnel'] ?? '',
    );
  }
}

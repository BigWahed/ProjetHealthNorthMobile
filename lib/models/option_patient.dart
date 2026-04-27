// Modele OptionPatient:
// cette classe represente une option visible dans "Mes options".
class OptionPatient {
  final int id;
  final String libelle;
  final String description;
  final String statut;

  OptionPatient({
    required this.id,
    required this.libelle,
    required this.description,
    required this.statut,
  });

  // Transforme un JSON de l'API en objet Dart OptionPatient.
  // On garde des valeurs par defaut pour eviter les crashs.
  factory OptionPatient.fromJson(Map<String, dynamic> json) {
    return OptionPatient(
      id: json['id'] ?? 0,
      libelle: json['libelle'] ?? '',
      description: json['description'] ?? '',
      statut: json['statut'] ?? '',
    );
  }
}

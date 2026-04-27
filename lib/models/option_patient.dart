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

  factory OptionPatient.fromJson(Map<String, dynamic> json) {
    return OptionPatient(
      id: json['id'] ?? 0,
      libelle: json['libelle'] ?? '',
      description: json['description'] ?? '',
      statut: json['statut'] ?? '',
    );
  }
}

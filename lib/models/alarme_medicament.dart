class AlarmeMedicament {
  final String medicament;
  final String posologie;
  final String frequence;
  final String momentPrise;

  AlarmeMedicament({
    required this.medicament,
    required this.posologie,
    required this.frequence,
    required this.momentPrise,
  });

  factory AlarmeMedicament.fromJson(Map<String, dynamic> json) {
    return AlarmeMedicament(
      medicament: json['medicament'] ?? '',
      posologie: json['posologie'] ?? '',
      frequence: json['frequence'] ?? '',
      momentPrise: json['momentPrise'] ?? json['moment_prise'] ?? '',
    );
  }
}

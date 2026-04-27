// Ce fichier represente un "modele" Dart.
// Un modele sert a transformer les donnees JSON de l'API
// en objet facile a utiliser dans l'application.
class Etablissement {
  final int id;
  final String nom;
  final String type;
  final String adresse;
  final String ville;
  final String codePostal;

  Etablissement({
    required this.id,
    required this.nom,
    required this.type,
    required this.adresse,
    required this.ville,
    required this.codePostal,
  });

  // Convertit une map JSON (venant de Symfony) en objet Etablissement.
  // On ajoute des valeurs par defaut pour eviter les crashs si un champ manque.
  factory Etablissement.fromJson(Map<String, dynamic> json) {
    return Etablissement(
      id: json['id'] ?? 0,
      nom: json['nom'] ?? '',
      type: json['type'] ?? '',
      adresse: json['adresse'] ?? '',
      ville: json['ville'] ?? '',
      codePostal: json['codePostal'] ?? '',
    );
  }
}

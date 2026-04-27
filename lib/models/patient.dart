// Modele Patient:
// cette classe represente les donnees utilisateur recues apres connexion.
class Patient {
  final int id;
  final String email;
  final String nom;
  final String prenom;
  final List<String> roles;

  Patient({
    required this.id,
    required this.email,
    required this.nom,
    required this.prenom,
    required this.roles,
  });

  // Transforme un JSON en objet Patient.
  // Exemple de JSON attendu:
  // {
  //   "id": 1,
  //   "email": "...",
  //   "nom": "...",
  //   "prenom": "...",
  //   "roles": ["ROLE_PATIENT"]
  // }
  factory Patient.fromJson(Map<String, dynamic> json) {
    return Patient(
      id: json['id'] ?? 0,
      email: json['email'] ?? '',
      nom: json['nom'] ?? '',
      prenom: json['prenom'] ?? '',
      roles: (json['roles'] as List<dynamic>? ?? <dynamic>[])
          .map((dynamic role) => role.toString())
          .toList(),
    );
  }
}

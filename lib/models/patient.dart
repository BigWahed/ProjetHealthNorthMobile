// Modele Patient:
// cette classe represente les donnees utilisateur recues apres connexion.
class Patient {
  final int id;
  final String email;
  final String nom;
  final String prenom;
  final List<String> roles;
  final String telephone;
  final String adresse;
  final String dateNaissance;
  final String photo;
  final String numeroSecuriteSociale;
  final String personneContact;
  final String telephonePersonneContact;
  final String medecinTraitant;

  Patient({
    required this.id,
    required this.email,
    required this.nom,
    required this.prenom,
    required this.roles,
    required this.telephone,
    required this.adresse,
    required this.dateNaissance,
    required this.photo,
    required this.numeroSecuriteSociale,
    required this.personneContact,
    required this.telephonePersonneContact,
    required this.medecinTraitant,
  });

  // Transforme un JSON en objet Patient.
  // Exemple de JSON attendu:
  // {
  //   "id": 1,
  //   "email": "...",
  //   "nom": "...",
  //   "prenom": "...",
  //   "roles": ["ROLE_PATIENT"]
  //   "telephone": "...",
  //   "adresse": "...",
  //   "dateNaissance": "...",
  //   "numeroSecuriteSociale": "...",
  //   "personneContact": "...",
  //   "telephonePersonneContact": "...",
  //   "medecinTraitant": "..."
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
      telephone: json['telephone'] ?? '',
      adresse: json['adresse'] ?? '',
      dateNaissance: json['dateNaissance'] ?? json['date_naissance'] ?? '',
      photo: json['photo'] ?? '',
      numeroSecuriteSociale:
          json['numeroSecuriteSociale'] ??
          json['numero_securite_sociale'] ??
          '',
      personneContact:
          json['personneContact'] ?? json['personne_contact'] ?? '',
      telephonePersonneContact:
          json['telephonePersonneContact'] ??
          json['telephone_personne_contact'] ??
          '',
      medecinTraitant:
          json['medecinTraitant'] ?? json['medecin_traitant'] ?? '',
    );
  }
}

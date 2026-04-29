# Fiche de tests fonctionnels - Application mobile Flutter Health NORTH

## Introduction
Tests manuels pour valider les fonctionnalites principales de l application mobile patient.

Architecture cible :
- Mobile : `HealhNorthMobile`
- API : `HealthNorthAPI` sur `http://127.0.0.1:8001`
- Base commune : `health_north2` (via API)

## Statut propose
- `A tester`
- `OK`
- `KO`

| N° | Fonctionnalite testee | Prerequis | Etapes | Resultat attendu | Statut |
|---|---|---|---|---|---|
| 1 | Lancement app mobile | Emulateur lance + projet ouvert | `flutter run` | Ecran connexion affiche | A tester |
| 2 | Connexion valide | API 8001 lancee | Saisir `patient1@healthnorth.fr` / `Password123!` | Connexion reussie + dashboard | A tester |
| 3 | Connexion invalide | App lancee | Mauvais mot de passe | Message erreur, reste sur login | A tester |
| 4 | Dashboard mobile | Patient connecte | Ouvrir dashboard | Cartes dossier/reservations/options/alarmes visibles | A tester |
| 5 | Dossier patient | Patient connecte | Ouvrir "Mon dossier" | Infos patient chargees depuis API | A tester |
| 6 | Reservations | Patient connecte | Ouvrir "Mes reservations" | Liste chargee depuis API | A tester |
| 7 | Options | Patient connecte | Ouvrir "Mes options" | Liste chargee depuis API | A tester |
| 8 | Alarmes medicaments | Patient connecte | Ouvrir "Mes alarmes medicaments" | Liste chargee depuis API | A tester |
| 9 | Deconnexion | Patient connecte | Cliquer "Se deconnecter" | Retour ecran connexion | A tester |
| 10 | API arretee | API stoppee | Ouvrir une page de donnees | Message erreur gere proprement | A tester |
| 11 | Isolation patient | Patient connecte | Verifier dossier + listes | Donnees du patient connecte uniquement | A tester |

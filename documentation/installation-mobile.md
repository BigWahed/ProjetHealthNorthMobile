# Documentation d’installation - Application mobile Flutter Health NORTH

## 1. Présentation rapide de l’application mobile
L’application mobile Health NORTH est destinée aux patients.  
Elle permet de consulter des informations de santé depuis un smartphone : connexion, dossier patient, réservations, options et alarmes médicaments.

L’application mobile ne communique pas directement avec la base de données.  
Elle passe par l’API Symfony de l’application web.

## 2. Technologies utilisées
- Flutter
- Dart
- VS Code
- API REST Symfony
- JSON
- Android Emulator

## 3. Prérequis
Avant de lancer le projet mobile, vérifier les points suivants :
- Flutter installé et fonctionnel
- VS Code installé
- Extension Flutter installée dans VS Code
- Émulateur Android fonctionnel
- Projet Symfony web disponible
- Serveur Symfony lancé
- Base de données `health_north2` disponible côté application web

## 4. Installation du projet mobile
1. Ouvrir le projet Flutter dans VS Code.
2. Ouvrir un terminal à la racine du projet.
3. Lancer la commande :

```bash
flutter pub get
```

4. Vérifier que l’émulateur Android est bien démarré.

## 5. Lancement du backend Symfony
Le backend doit être lancé depuis le projet web Symfony avec la commande suivante :

```bash
php -S 127.0.0.1:8000 -t public
```

Cette commande démarre le serveur local Symfony sur le port `8000`.

## 6. Lancement de l’application mobile
Depuis le projet Flutter, lancer :

```bash
flutter run
```

## 7. URL API importante
- Côté navigateur PC : `http://127.0.0.1:8000`
- Côté émulateur Android : `http://10.0.2.2:8000`

Explication simple :  
`10.0.2.2` est l’adresse spéciale qui permet à l’émulateur Android d’accéder au serveur local du PC.

## 8. Compte de test
- Email : `patient1@healthnorth.fr`
- Mot de passe : `Password123!`

## 9. Écrans disponibles
- Écran de connexion
- Dashboard patient
- Dossier patient
- Réservations
- Options
- Alarmes médicaments

## 10. Routes API utilisées
- `POST /api/login`
- `GET /api/mobile/patient/{id}/dossier`
- `GET /api/mobile/patient/{id}/rendez-vous`
- `GET /api/mobile/patient/{id}/options`
- `GET /api/mobile/patient/{id}/alarmes-medicaments`

## 11. Architecture simple
Schéma de fonctionnement :

```text
Application mobile Flutter
        |
        | Requêtes HTTP JSON
        v
API Symfony
        |
        | Doctrine ORM
        v
Base de données health_north2
```

## 12. Problèmes fréquents
- Si l’API ne répond pas, vérifier que Symfony est bien lancé.
- Si l’émulateur ne se connecte pas, vérifier que l’URL utilisée est `10.0.2.2`.
- Si le login échoue, vérifier les identifiants de test.
- Si les données ne s’affichent pas, vérifier les fixtures côté Symfony.

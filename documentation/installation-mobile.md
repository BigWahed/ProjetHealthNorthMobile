# Documentation installation - Application mobile Flutter Health NORTH

## 1) Presentation
Application mobile patient (Flutter) :
- connexion
- dossier patient
- rendez-vous
- options
- alarmes medicaments

Le mobile ne se connecte jamais directement a MySQL.
Il passe par l API Symfony separee `HealthNorthAPI`.

## 2) Prerequis
- Flutter installe
- emulateur Android lance (ou Chrome pour Flutter Web)
- projet mobile : `C:\Users\BigWahed\Documents\HealhNorthMobile`
- API Symfony separee disponible : `C:\xampp\htdocs\HealthNorthAPI`

## 3) Installer les dependances mobile
Depuis le dossier mobile :

```bash
flutter pub get
```

## 4) Lancer l API (obligatoire)
Depuis `C:\xampp\htdocs\HealthNorthAPI` :

```bash
php -S 127.0.0.1:8001 -t public
```

## 5) Lancer le web (optionnel pour tests metier)
Depuis `C:\xampp\htdocs\HealthNorth` :

```bash
php -S 127.0.0.1:8000 -t public
```

## 6) URL API utilisees par Flutter
- Web : `http://127.0.0.1:8001`
- Android Emulator : `http://10.0.2.2:8001`

Ces URLs sont configurees dans :
- `lib/services/api_service.dart`

## 7) Lancer l application mobile
```bash
flutter run
```

## 8) Compte de test
- Email : `patient1@healthnorth.fr`
- Mot de passe : `Password123!`

## 9) Routes API utilisees
- `POST /api/login`
- `GET /api/mobile/patient/{id}/dossier`
- `GET /api/mobile/patient/{id}/rendez-vous`
- `GET /api/mobile/patient/{id}/options`
- `GET /api/mobile/patient/{id}/alarmes-medicaments`

## 10) Schema
```text
Mobile Flutter (HealhNorthMobile)
        |
        | HTTP JSON
        v
HealthNorthAPI (Symfony, port 8001)
        |
        | Doctrine ORM
        v
Base MySQL health_north2
```

## 11) Problemes frequents
- Si l API ne repond pas : verifier que `HealthNorthAPI` tourne sur `8001`.
- Si Android ne se connecte pas : verifier `10.0.2.2:8001`.
- Si login KO : verifier les identifiants de test.

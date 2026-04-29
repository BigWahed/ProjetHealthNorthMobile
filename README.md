# HealhNorthMobile

Application mobile Flutter patient pour le projet Health NORTH.

## Architecture
- Web Symfony : `C:\xampp\htdocs\HealthNorth` (`http://127.0.0.1:8000`)
- API Symfony separee : `C:\xampp\htdocs\HealthNorthAPI` (`http://127.0.0.1:8001`)
- Mobile Flutter : `C:\Users\BigWahed\Documents\HealhNorthMobile`
- Base commune : `health_north2` (acces uniquement via API)

## Demarrage rapide
1. Lancer l API :
```bash
cd C:\xampp\htdocs\HealthNorthAPI
php -S 127.0.0.1:8001 -t public
```

2. Dans le projet mobile :
```bash
flutter pub get
flutter run
```

## URL API configurees
Dans `lib/services/api_service.dart` :
- Web : `http://127.0.0.1:8001`
- Android Emulator : `http://10.0.2.2:8001`

// Test Flutter tres simple:
// on verifie juste que l'ecran de connexion s'affiche bien.
import 'package:flutter_test/flutter_test.dart';

import 'package:healthnorthmobile/main.dart';

void main() {
  testWidgets('L ecran de connexion s affiche', (WidgetTester tester) async {
    // Lance l'application.
    await tester.pumpWidget(const HealthNorthApp());

    // Verifie les textes importants de l'ecran.
    expect(find.text('Health NORTH - Connexion'), findsOneWidget);
    expect(find.text('Se connecter'), findsOneWidget);
  });
}

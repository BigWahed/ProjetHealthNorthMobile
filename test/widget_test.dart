// Test Flutter tres simple:
// on verifie juste que l'ecran principal s'affiche bien.
import 'package:flutter_test/flutter_test.dart';

import 'package:healthnorthmobile/main.dart';

void main() {
  testWidgets('L ecran de test API s affiche', (WidgetTester tester) async {
    // Lance l'application.
    await tester.pumpWidget(const HealthNorthApp());

    // Verifie les textes importants de l'ecran.
    expect(find.text('Health NORTH - Test API'), findsOneWidget);
    expect(find.text('Tester l\'API'), findsOneWidget);
  });
}

import 'package:flutter_test/flutter_test.dart';

import 'package:healthnorthmobile/main.dart';

void main() {
  testWidgets('L ecran de connexion s affiche', (WidgetTester tester) async {
    await tester.pumpWidget(const HealthNorthApp());

    expect(find.text('Health NORTH'), findsOneWidget);
    expect(find.text('Se connecter'), findsOneWidget);
  });
}

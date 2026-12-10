import 'package:flutter_test/flutter_test.dart';
import 'package:ma_bibliotheque/main.dart';

void main() {
  testWidgets('Verification de la page accueil',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Ma Bibliothèque'), findsOneWidget);
    expect(find.text('Recherche'), findsOneWidget);
    expect(find.text('Favoris'), findsWidgets);
    expect(find.text('Profil'), findsWidgets);
  });
}
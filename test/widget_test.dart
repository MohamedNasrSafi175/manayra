import 'package:flutter_test/flutter_test.dart';

import 'package:mounir_mobile/main.dart';

void main() {
  testWidgets('Manayra supports AR/EN, Dark/Light, photos, albums and songs',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ManayraApp());

    // Initial Arabic state
    expect(find.text('منايره'), findsOneWidget);
    expect(find.text('1 / 3'), findsOneWidget);
    expect(find.text('بورتريه حي — دورتموند 2019'), findsOneWidget);

    // Switch language to English
    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();
    expect(find.text('Manayra'), findsOneWidget);
    expect(find.text('Live Portrait — Dortmund 2019'), findsOneWidget);

    // Switch theme to Light mode
    await tester.tap(find.byTooltip('Light mode'));
    await tester.pump();
    expect(find.byTooltip('Dark mode'), findsOneWidget);

    // Switch back to Arabic
    await tester.tap(find.text('عربي'));
    await tester.pumpAndSettle();
    expect(find.text('منايره'), findsOneWidget);

    // Open Songs/Albums tab
    await tester.tap(find.text('الأغاني'));
    await tester.pumpAndSettle();
    expect(find.text('شبابيك'), findsWidgets);
    expect(find.text('الليلة يا سمرا'), findsOneWidget);

    // Open Favorites tab
    await tester.tap(find.text('المفضلة'));
    await tester.pumpAndSettle();
    expect(find.text('لما النسيم'), findsOneWidget);
    expect(find.text('يونس'), findsOneWidget);
  });
}

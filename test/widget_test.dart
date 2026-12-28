import 'package:flutter_test/flutter_test.dart';

import 'package:mounir_mobile/data/mounir_data.dart';
import 'package:mounir_mobile/main.dart';

void main() {
  testWidgets('Weiri renders clips, albums, biography, favorites and toggles',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ManayraApp());

    // Arabic initial screen on Clips tab (no personal photos tab inside app)
    expect(find.text('ويري'), findsOneWidget);
    expect(find.text('الصور'), findsNothing);
    expect(find.text('الكليبات'), findsOneWidget);
    expect(find.text('السيرة'), findsOneWidget);
    expect(totalClipsCount, greaterThanOrEqualTo(25));
    expect(totalSongsCount, greaterThanOrEqualTo(180));
    expect(kMounirAlbums.first.year, '1977');
    expect(kMounirAlbums.last.year, '2022–2025');

    // Switch language to English
    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();
    expect(find.text('Weiri'), findsOneWidget);
    expect(find.text('Clips'), findsOneWidget);

    // Switch theme to Light mode
    await tester.tap(find.byTooltip('Light mode'));
    await tester.pump();
    expect(find.byTooltip('Dark mode'), findsOneWidget);

    // Switch back to Arabic
    await tester.tap(find.text('عربي'));
    await tester.pumpAndSettle();
    expect(find.text('ويري'), findsOneWidget);

    // Navigate to Albums tab
    await tester.tap(find.text('الألبومات'));
    await tester.pumpAndSettle();
    expect(find.text('علموني عنيكي'), findsWidgets);

    // Navigate to Biography / Story tab
    await tester.tap(find.text('السيرة'));
    await tester.pumpAndSettle();
    expect(find.text('قصة حياته'), findsOneWidget);
    expect(find.text('النشأة والجذور النوبية'), findsOneWidget);

    // Navigate to Favorites tab
    await tester.tap(find.text('المفضلة'));
    await tester.pumpAndSettle();
    expect(find.text('لما النسيم'), findsOneWidget);
    expect(find.text('يونس'), findsOneWidget);
  });
}

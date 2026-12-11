import 'package:flutter_test/flutter_test.dart';
import 'package:ngirit/app/widgets/quota_card.dart';
import 'package:ngirit/app/widgets/top_bar.dart';
import 'package:ngirit/main.dart';

void main() {
  testWidgets('Home screen renders top bar and quota card', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    expect(find.byType(TopBar), findsOneWidget);
    expect(find.byType(QuotaCard), findsOneWidget);
    expect(find.text('Uang Tersisa'), findsOneWidget);
    expect(find.text('Uang Terpakai'), findsOneWidget);
    expect(find.text('Sampai'), findsOneWidget);
  });
}

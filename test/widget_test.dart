import 'package:flutter_test/flutter_test.dart';
import 'package:ngirit/app/widgets/quota_card.dart';
import 'package:ngirit/app/widgets/spending_category_card.dart';
import 'package:ngirit/app/widgets/top_bar.dart';
import 'package:ngirit/main.dart';

void main() {
  testWidgets('Home screen renders top bar, quota card, and spending list', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    expect(find.byType(TopBar), findsOneWidget);
    expect(find.byType(QuotaCard), findsOneWidget);
    expect(find.text('Ringkasan Pengeluaran'), findsOneWidget);
    expect(find.byType(SpendingCategoryCard), findsNWidgets(4));
  });
}

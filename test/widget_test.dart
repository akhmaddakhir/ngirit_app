import 'package:flutter_test/flutter_test.dart';
import 'package:ngirit/app/widgets/bottom_nav_bar.dart';
import 'package:ngirit/app/widgets/quota_card.dart';
import 'package:ngirit/app/widgets/spending_category_card.dart';
import 'package:ngirit/app/widgets/top_bar.dart';
import 'package:ngirit/main.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

void main() {
  testWidgets('Home screen renders core widgets and animates bottom nav tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    expect(find.byType(TopBar), findsOneWidget);
    expect(find.byType(QuotaCard), findsOneWidget);
    expect(find.byType(SpendingCategoryCard), findsNWidgets(4));
    expect(find.byType(BottomNavBar), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);

    await tester.tap(find.byIcon(PhosphorIconsBold.wallet));
    await tester.pumpAndSettle();
    expect(find.text('Jatah'), findsOneWidget);

    await tester.tap(find.byIcon(PhosphorIconsBold.scales));
    await tester.pumpAndSettle();
    expect(find.text('Nego'), findsOneWidget);

    await tester.tap(find.byIcon(PhosphorIconsBold.user).last);
    await tester.pumpAndSettle();
    expect(find.text('Profil'), findsOneWidget);
  });
}

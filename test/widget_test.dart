import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ngirit/app/widgets/bottom_nav_bar.dart';
import 'package:ngirit/app/widgets/quota_card.dart';
import 'package:ngirit/app/widgets/spending_category_card.dart';
import 'package:ngirit/app/widgets/top_bar.dart';
import 'package:ngirit/main.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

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

    await tester.tap(find.byIcon(IconsaxPlusLinear.wallet_2));
    await tester.pumpAndSettle();
    expect(
      tester.widget<IndexedStack>(find.byType(IndexedStack).first).index,
      1,
    );
    expect(find.text('Catatan Jatah'), findsOneWidget);

    await tester.tap(find.byIcon(IconsaxPlusLinear.key));
    await tester.pumpAndSettle();
    expect(
      tester.widget<IndexedStack>(find.byType(IndexedStack).first).index,
      2,
    );
    expect(find.text('Riwayat Nego'), findsOneWidget);

    await tester.tap(find.byIcon(IconsaxPlusLinear.user));
    await tester.pumpAndSettle();
    expect(
      tester.widget<IndexedStack>(find.byType(IndexedStack).first).index,
      3,
    );
    expect(find.text('Pengaturan'), findsOneWidget);
    expect(find.text('Keluar Akun'), findsOneWidget);
  });
}

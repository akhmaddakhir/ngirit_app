import 'package:flutter_test/flutter_test.dart';
import 'package:ngirit/app/widgets/top_bar.dart';
import 'package:ngirit/main.dart';

void main() {
  testWidgets('Home screen renders top bar', (WidgetTester tester) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    expect(find.byType(TopBar), findsOneWidget);
    expect(find.text('Pengguna'), findsOneWidget);
  });
}

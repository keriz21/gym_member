import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_member/app.dart';

void main() {
  testWidgets('HomeScreen renders Class Mode and switches to Fitness Mode', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: KinetikApp(),
      ),
    );

    expect(find.text('Hi, Raka'), findsOneWidget);
    expect(find.text('10-Class Studio Pack'), findsOneWidget);
    expect(find.text('Pilates Reformer • 18:00 WIB'), findsOneWidget);

    await tester.tap(find.text('Fitness').first);
    await tester.pumpAndSettle();

    expect(find.text('All-Access Fitness'), findsOneWidget);
    expect(find.text('Explore Exercises'), findsOneWidget);
    expect(find.text('Equipment Catalog'), findsOneWidget);
  });
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_member/app.dart';
import 'package:material_ui/material_ui.dart';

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

  testWidgets('QR & NFC Access opens from bottom bar and simulates check-in', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: KinetikApp(),
      ),
    );

    await tester.tap(find.text('QR'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('QR & NFC Access'), findsOneWidget);
    expect(find.text('LIVE'), findsOneWidget);
    expect(find.text('Simulate Scan'), findsOneWidget);

    await tester.tap(find.text('NFC Tap'));
    await tester.pump();

    expect(find.text('Ready for NFC Tap'), findsOneWidget);
    expect(find.text('Simulate NFC Tap'), findsOneWidget);

    await tester.ensureVisible(find.text('Simulate NFC Tap'));
    await tester.tap(find.text('Simulate NFC Tap'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Access Granted'), findsOneWidget);
    expect(find.text('Done'), findsOneWidget);

    await tester.tap(find.text('Done'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Hi, Raka'), findsOneWidget);

    // Reopen QR & NFC Access and verify timer resets to 01:00.
    await tester.tap(find.text('QR'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('01:00'), findsOneWidget);
  });

  testWidgets('ClassScheduleScreen filters and toggles booking', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: KinetikApp(),
      ),
    );

    await tester.tap(find.text('Classes'));
    await tester.pumpAndSettle();

    expect(find.text('Class Schedule'), findsOneWidget);
    expect(find.text('6 left'), findsOneWidget);
    expect(find.text('Pilates Reformer'), findsOneWidget);
    expect(find.text('Vinyasa Flow Yoga'), findsOneWidget);

    await tester.tap(find.text('Yoga'));
    await tester.pumpAndSettle();

    expect(find.text('Vinyasa Flow Yoga'), findsOneWidget);
    expect(find.text('Pilates Reformer'), findsNothing);

    await tester.tap(find.text('Book'));
    await tester.pumpAndSettle();

    expect(find.text('Booked'), findsOneWidget);
    expect(find.text('5 left'), findsOneWidget);
  });

  testWidgets('FitnessOpenGymScreen filters exercises and opens Equipment tab', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: KinetikApp(),
      ),
    );

    await tester.tap(find.text('Fitness').last);
    await tester.pumpAndSettle();

    expect(find.text('Open Gym'), findsOneWidget);
    expect(find.text('24 / 60 active'), findsOneWidget);
    expect(find.text('Incline Dumbbell Press'), findsOneWidget);

    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();

    expect(find.text('Chest-Supported Row'), findsOneWidget);
    expect(find.text('Incline Dumbbell Press'), findsNothing);

    await tester.tap(find.text('Equipment'));
    await tester.pumpAndSettle();

    expect(find.text('Eleiko Half Racks (×6)'), findsOneWidget);
    expect(find.text('Concept2 RowErg & SkiErg'), findsOneWidget);
  });

  testWidgets('VisitHistoryScreen displays metrics, calendar, and logs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: KinetikApp(),
      ),
    );

    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();

    expect(find.text('Visit History'), findsOneWidget);
    expect(find.text('12 Visits'), findsOneWidget);
    expect(find.text('4-Week Streak'), findsOneWidget);
    expect(find.text('November 2026'), findsOneWidget);
    expect(find.text('Pilates Reformer'), findsOneWidget);
    expect(find.text('Vinyasa Flow Yoga'), findsOneWidget);
  });

  testWidgets('ProfileScreen opens from Home and toggles Dark Mode', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: KinetikApp(),
      ),
    );

    await tester.tap(find.text('R'));
    await tester.pumpAndSettle();

    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Raka Pratama'), findsOneWidget);
    expect(find.text('Dark Mode'), findsOneWidget);
    expect(find.text('Dark Boutique theme active'), findsOneWidget);

    await tester.tap(find.text('Dark Mode'));
    await tester.pumpAndSettle();

    // Tap the Switch widget to toggle light mode.
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    expect(find.text('Light theme active'), findsOneWidget);
  });
}

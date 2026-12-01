import 'package:gym_member/features/history/domain/check_in_record.dart';

/// Seeded November 2026 check-in data matching visit_history/code.html.
abstract final class SeedHistory {
  static const Set<int> checkedInDays = {
    2,
    4,
    6,
    8,
    10,
    12,
    14,
    16,
    19,
    27,
    29,
    30,
  };

  static const List<CheckInRecord> initialRecords = [
    CheckInRecord(
      id: 'CHK-12',
      dayOfMonth: 30,
      dateAndTimeLabel: 'Today • 18:00',
      title: 'Pilates Reformer',
      isToday: true,
    ),
    CheckInRecord(
      id: 'CHK-11',
      dayOfMonth: 29,
      dateAndTimeLabel: 'Nov 29 • 07:30',
      title: 'Vinyasa Flow Yoga',
    ),
    CheckInRecord(
      id: 'CHK-10',
      dayOfMonth: 27,
      dateAndTimeLabel: 'Nov 27 • 19:00',
      title: 'Open Gym',
    ),
    CheckInRecord(
      id: 'CHK-09',
      dayOfMonth: 19,
      dateAndTimeLabel: 'Nov 19 • 18:30',
      title: 'Metabolic Strength',
    ),
    CheckInRecord(
      id: 'CHK-08',
      dayOfMonth: 16,
      dateAndTimeLabel: 'Nov 16 • 08:00',
      title: 'Open Gym',
    ),
  ];
}

/// Immutable check-in log entry for VisitHistoryScreen.
class CheckInRecord {
  const CheckInRecord({
    required this.id,
    required this.dayOfMonth,
    required this.dateAndTimeLabel,
    required this.title,
    this.isToday = false,
  });

  final String id;
  final int dayOfMonth;
  final String dateAndTimeLabel;
  final String title;
  final bool isToday;
}

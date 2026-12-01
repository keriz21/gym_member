import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_member/features/history/data/seed_history.dart';
import 'package:gym_member/features/history/domain/check_in_record.dart';

/// Immutable state for VisitHistoryScreen.
class HistoryState {
  const HistoryState({
    required this.monthlyVisits,
    required this.weeklyStreak,
    required this.checkedInDays,
    required this.selectedDay,
    required this.records,
  });

  final int monthlyVisits;
  final int weeklyStreak;
  final Set<int> checkedInDays;
  final int? selectedDay;
  final List<CheckInRecord> records;

  List<CheckInRecord> get visibleRecords {
    if (selectedDay == null) return records;
    return records.where((r) => r.dayOfMonth == selectedDay).toList();
  }

  HistoryState copyWith({
    int? monthlyVisits,
    int? weeklyStreak,
    Set<int>? checkedInDays,
    int? Function()? selectedDay,
    List<CheckInRecord>? records,
  }) {
    return HistoryState(
      monthlyVisits: monthlyVisits ?? this.monthlyVisits,
      weeklyStreak: weeklyStreak ?? this.weeklyStreak,
      checkedInDays: checkedInDays ?? this.checkedInDays,
      selectedDay: selectedDay != null ? selectedDay() : this.selectedDay,
      records: records ?? this.records,
    );
  }
}

/// Manages visit history, calendar date selection, and live check-in logging.
class HistoryNotifier extends Notifier<HistoryState> {
  @override
  HistoryState build() {
    return const HistoryState(
      monthlyVisits: 12,
      weeklyStreak: 4,
      checkedInDays: SeedHistory.checkedInDays,
      selectedDay: null,
      records: SeedHistory.initialRecords,
    );
  }

  void toggleDay(int day) {
    if (state.selectedDay == day) {
      state = state.copyWith(selectedDay: () => null);
    } else {
      state = state.copyWith(selectedDay: () => day);
    }
  }

  void clearSelection() {
    state = state.copyWith(selectedDay: () => null);
  }

  /// Prepends a new verified check-in from QR/NFC Demo mode.
  void recordCheckIn({
    required String title,
    required String time,
  }) {
    final newRecord = CheckInRecord(
      id: 'CHK-${DateTime.now().millisecondsSinceEpoch}',
      dayOfMonth: 30,
      dateAndTimeLabel: 'Today • $time',
      title: title,
      isToday: true,
    );

    state = state.copyWith(
      monthlyVisits: state.monthlyVisits + 1,
      checkedInDays: {...state.checkedInDays, 30},
      records: [newRecord, ...state.records],
    );
  }
}

final historyProvider = NotifierProvider<HistoryNotifier, HistoryState>(
  HistoryNotifier.new,
);

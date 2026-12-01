/// Discipline categories for studio classes.
enum ClassCategory {
  all('All'),
  pilates('Pilates'),
  yoga('Yoga'),
  strength('Strength'),
  martialArts('Martial Arts');

  const ClassCategory(this.label);
  final String label;
}

/// Day item in the 7-day horizontal schedule strip.
class ScheduleDay {
  const ScheduleDay({
    required this.key,
    required this.dayLabel,
    required this.dateNumber,
  });

  final String key;
  final String dayLabel;
  final String dateNumber;
}

/// Immutable studio class schedule item.
class ClassItem {
  const ClassItem({
    required this.id,
    required this.dayKey,
    required this.timeAndDuration,
    required this.title,
    required this.instructorAndRoom,
    required this.equipmentNote,
    required this.category,
    required this.spotsLeft,
    required this.isBooked,
  });

  final String id;
  final String dayKey;
  final String timeAndDuration;
  final String title;
  final String instructorAndRoom;
  final String equipmentNote;
  final ClassCategory category;
  final int spotsLeft;
  final bool isBooked;

  bool get isFull => spotsLeft <= 0 && !isBooked;
  bool get isLowSpots => spotsLeft > 0 && spotsLeft <= 2;

  ClassItem copyWith({
    int? spotsLeft,
    bool? isBooked,
  }) {
    return ClassItem(
      id: id,
      dayKey: dayKey,
      timeAndDuration: timeAndDuration,
      title: title,
      instructorAndRoom: instructorAndRoom,
      equipmentNote: equipmentNote,
      category: category,
      spotsLeft: spotsLeft ?? this.spotsLeft,
      isBooked: isBooked ?? this.isBooked,
    );
  }
}

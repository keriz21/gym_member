import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_member/features/classes/data/seed_classes.dart';
import 'package:gym_member/features/classes/domain/class_schedule.dart';

/// Immutable state for ClassScheduleScreen.
class ClassesState {
  const ClassesState({
    required this.selectedDayKey,
    required this.selectedCategory,
    required this.classes,
    required this.remainingQuota,
  });

  final String selectedDayKey;
  final ClassCategory selectedCategory;
  final List<ClassItem> classes;
  final int remainingQuota;

  List<ClassItem> get filteredClasses {
    return classes.where((item) {
      final matchesDay = item.dayKey == selectedDayKey;
      final matchesCategory =
          selectedCategory == ClassCategory.all ||
          item.category == selectedCategory;
      return matchesDay && matchesCategory;
    }).toList();
  }

  ClassesState copyWith({
    String? selectedDayKey,
    ClassCategory? selectedCategory,
    List<ClassItem>? classes,
    int? remainingQuota,
  }) {
    return ClassesState(
      selectedDayKey: selectedDayKey ?? this.selectedDayKey,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      classes: classes ?? this.classes,
      remainingQuota: remainingQuota ?? this.remainingQuota,
    );
  }
}

/// Manages class schedule filtering and local booking state.
class ClassesNotifier extends Notifier<ClassesState> {
  @override
  ClassesState build() {
    return const ClassesState(
      selectedDayKey: '2026-11-30',
      selectedCategory: ClassCategory.all,
      classes: SeedClasses.initialClasses,
      remainingQuota: 6,
    );
  }

  void selectDay(String dayKey) {
    state = state.copyWith(selectedDayKey: dayKey);
  }

  void selectCategory(ClassCategory category) {
    state = state.copyWith(selectedCategory: category);
  }

  void resetCategory() {
    state = state.copyWith(selectedCategory: ClassCategory.all);
  }

  void toggleBooking(String classId) {
    final updated = <ClassItem>[];
    var quotaDelta = 0;

    for (final item in state.classes) {
      if (item.id != classId) {
        updated.add(item);
        continue;
      }

      if (item.isBooked) {
        quotaDelta = 1;
        updated.add(
          item.copyWith(
            isBooked: false,
            spotsLeft: item.spotsLeft + 1,
          ),
        );
      } else if (item.spotsLeft > 0 && state.remainingQuota > 0) {
        quotaDelta = -1;
        updated.add(
          item.copyWith(
            isBooked: true,
            spotsLeft: item.spotsLeft - 1,
          ),
        );
      } else {
        updated.add(item);
      }
    }

    state = state.copyWith(
      classes: updated,
      remainingQuota: state.remainingQuota + quotaDelta,
    );
  }
}

final classesProvider = NotifierProvider<ClassesNotifier, ClassesState>(
  ClassesNotifier.new,
);

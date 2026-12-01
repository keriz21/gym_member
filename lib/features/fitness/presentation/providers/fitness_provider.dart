import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_member/features/fitness/data/seed_fitness.dart';
import 'package:gym_member/features/fitness/domain/fitness_models.dart';

/// Immutable state for FitnessOpenGymScreen.
class FitnessState {
  const FitnessState({
    required this.activeSubTab,
    required this.selectedMuscle,
    required this.exercises,
    required this.equipment,
  });

  final FitnessSubTab activeSubTab;
  final MuscleGroup selectedMuscle;
  final List<ExerciseItem> exercises;
  final List<EquipmentItem> equipment;

  List<ExerciseItem> get filteredExercises {
    if (selectedMuscle == MuscleGroup.all) return exercises;
    return exercises
        .where((item) => item.muscleGroup == selectedMuscle)
        .toList();
  }

  FitnessState copyWith({
    FitnessSubTab? activeSubTab,
    MuscleGroup? selectedMuscle,
  }) {
    return FitnessState(
      activeSubTab: activeSubTab ?? this.activeSubTab,
      selectedMuscle: selectedMuscle ?? this.selectedMuscle,
      exercises: exercises,
      equipment: equipment,
    );
  }
}

/// Manages Fitness sub-tabs (Explore | Equipment) and muscle group filtering.
class FitnessNotifier extends Notifier<FitnessState> {
  @override
  FitnessState build() {
    return const FitnessState(
      activeSubTab: FitnessSubTab.explore,
      selectedMuscle: MuscleGroup.all,
      exercises: SeedFitness.exercises,
      equipment: SeedFitness.equipment,
    );
  }

  void setSubTab(FitnessSubTab tab) {
    state = state.copyWith(activeSubTab: tab);
  }

  void setMuscleGroup(MuscleGroup muscle) {
    state = state.copyWith(selectedMuscle: muscle);
  }

  void resetMuscleFilter() {
    state = state.copyWith(selectedMuscle: MuscleGroup.all);
  }
}

final fitnessProvider = NotifierProvider<FitnessNotifier, FitnessState>(
  FitnessNotifier.new,
);

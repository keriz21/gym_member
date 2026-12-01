/// Sub-tabs inside FitnessOpenGymScreen.
enum FitnessSubTab {
  explore('Explore'),
  equipment('Equipment');

  const FitnessSubTab(this.label);
  final String label;
}

/// Muscle group filter for the Exercise Library.
enum MuscleGroup {
  all('All'),
  chest('Chest'),
  back('Back'),
  legs('Legs'),
  shoulders('Shoulders');

  const MuscleGroup(this.label);
  final String label;
}

/// Exercise item in the Explore sub-tab.
class ExerciseItem {
  const ExerciseItem({
    required this.id,
    required this.name,
    required this.targetAndEquipment,
    required this.muscleGroup,
    required this.mechanicTag,
  });

  final String id;
  final String name;
  final String targetAndEquipment;
  final MuscleGroup muscleGroup;
  final String mechanicTag;
}

/// Equipment item in the Equipment Catalog sub-tab.
class EquipmentItem {
  const EquipmentItem({
    required this.id,
    required this.name,
    required this.zoneAndUnits,
    required this.availabilityLabel,
    this.isPrimaryHighlight = false,
  });

  final String id;
  final String name;
  final String zoneAndUnits;
  final String availabilityLabel;
  final bool isPrimaryHighlight;
}

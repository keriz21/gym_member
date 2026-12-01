import 'package:gym_member/features/fitness/domain/fitness_models.dart';

/// Seeded exercises and equipment catalog for Kinetik Senopati Open Gym.
abstract final class SeedFitness {
  static const List<ExerciseItem> exercises = [
    ExerciseItem(
      id: 'EX-01',
      name: 'Incline Dumbbell Press',
      targetAndEquipment: 'Upper Chest • Free Weights',
      muscleGroup: MuscleGroup.chest,
      mechanicTag: 'Compound',
    ),
    ExerciseItem(
      id: 'EX-02',
      name: 'Pec Deck Fly',
      targetAndEquipment: 'Chest • Machine',
      muscleGroup: MuscleGroup.chest,
      mechanicTag: 'Isolation',
    ),
    ExerciseItem(
      id: 'EX-03',
      name: 'Chest-Supported Row',
      targetAndEquipment: 'Mid Back • Plate-Loaded',
      muscleGroup: MuscleGroup.back,
      mechanicTag: 'Compound',
    ),
    ExerciseItem(
      id: 'EX-04',
      name: 'Bulgarian Split Squat',
      targetAndEquipment: 'Quads & Glutes • Dumbbell',
      muscleGroup: MuscleGroup.legs,
      mechanicTag: 'Unilateral',
    ),
    ExerciseItem(
      id: 'EX-05',
      name: 'Rear Delt Face Pull',
      targetAndEquipment: 'Rear Delts • Rope Cable',
      muscleGroup: MuscleGroup.shoulders,
      mechanicTag: 'Isolation',
    ),
  ];

  static const List<EquipmentItem> equipment = [
    EquipmentItem(
      id: 'EQ-01',
      name: 'Eleiko Half Racks (×6)',
      zoneAndUnits: 'Free Weights Zone • Olympic plates',
      availabilityLabel: '3 free',
    ),
    EquipmentItem(
      id: 'EQ-02',
      name: 'Technogym Dual Pulley',
      zoneAndUnits: 'Cable Zone • 4 stations',
      availabilityLabel: 'Available',
    ),
    EquipmentItem(
      id: 'EQ-03',
      name: 'Dumbbells (2kg – 45kg)',
      zoneAndUnits: 'Free Weights Zone • 5 adjustable benches',
      availabilityLabel: 'Available',
    ),
    EquipmentItem(
      id: 'EQ-04',
      name: 'Concept2 RowErg & SkiErg',
      zoneAndUnits: 'Cardio & Conditioning • 8 units',
      availabilityLabel: '4 free',
      isPrimaryHighlight: true,
    ),
    EquipmentItem(
      id: 'EQ-05',
      name: '25m Functional Turf & Sleds',
      zoneAndUnits: 'Turf Zone • Kettlebells & plyo boxes',
      availabilityLabel: 'Open',
    ),
  ];
}

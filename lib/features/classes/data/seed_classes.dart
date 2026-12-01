import 'package:gym_member/features/classes/domain/class_schedule.dart';

/// Seeded 7-day strip and realistic studio classes for Kinetik Senopati.
abstract final class SeedClasses {
  static const List<ScheduleDay> weekDays = [
    ScheduleDay(key: '2026-11-30', dayLabel: 'Mon', dateNumber: '30'),
    ScheduleDay(key: '2026-12-01', dayLabel: 'Tue', dateNumber: '01'),
    ScheduleDay(key: '2026-12-02', dayLabel: 'Wed', dateNumber: '02'),
    ScheduleDay(key: '2026-12-03', dayLabel: 'Thu', dateNumber: '03'),
    ScheduleDay(key: '2026-12-04', dayLabel: 'Fri', dateNumber: '04'),
    ScheduleDay(key: '2026-12-05', dayLabel: 'Sat', dateNumber: '05'),
    ScheduleDay(key: '2026-12-06', dayLabel: 'Sun', dateNumber: '06'),
  ];

  static const List<ClassItem> initialClasses = [
    // Mon 30
    ClassItem(
      id: 'CLS-20261130-1800',
      dayKey: '2026-11-30',
      timeAndDuration: '18:00 WIB • 50 min',
      title: 'Pilates Reformer',
      instructorAndRoom: 'Coach Nadia • Studio B',
      equipmentNote: 'Mat & Reformer',
      category: ClassCategory.pilates,
      spotsLeft: 2,
      isBooked: true,
    ),
    ClassItem(
      id: 'CLS-20261130-1915',
      dayKey: '2026-11-30',
      timeAndDuration: '19:15 WIB • 60 min',
      title: 'Vinyasa Flow Yoga',
      instructorAndRoom: 'Coach Maya • Sanctuary A',
      equipmentNote: 'All levels',
      category: ClassCategory.yoga,
      spotsLeft: 2,
      isBooked: false,
    ),
    ClassItem(
      id: 'CLS-20261130-2000',
      dayKey: '2026-11-30',
      timeAndDuration: '20:00 WIB • 45 min',
      title: 'Metabolic Strength',
      instructorAndRoom: 'Coach Bima • Turf Lab',
      equipmentNote: 'Kettlebell & Sled',
      category: ClassCategory.strength,
      spotsLeft: 7,
      isBooked: false,
    ),
    ClassItem(
      id: 'CLS-20261130-2030',
      dayKey: '2026-11-30',
      timeAndDuration: '20:30 WIB • 60 min',
      title: 'Muay Thai Conditioning',
      instructorAndRoom: 'Coach Reza • Combat Studio',
      equipmentNote: 'Wraps required',
      category: ClassCategory.martialArts,
      spotsLeft: 0,
      isBooked: false,
    ),

    // Tue 01
    ClassItem(
      id: 'CLS-20261201-0730',
      dayKey: '2026-12-01',
      timeAndDuration: '07:30 WIB • 50 min',
      title: 'Morning Core Pilates',
      instructorAndRoom: 'Coach Nadia • Studio B',
      equipmentNote: 'Mat & Reformer',
      category: ClassCategory.pilates,
      spotsLeft: 5,
      isBooked: false,
    ),
    ClassItem(
      id: 'CLS-20261201-1830',
      dayKey: '2026-12-01',
      timeAndDuration: '18:30 WIB • 50 min',
      title: 'Hypertrophy & Conditioning',
      instructorAndRoom: 'Coach Bima • Turf Lab',
      equipmentNote: 'Barbell & Dumbbells',
      category: ClassCategory.strength,
      spotsLeft: 4,
      isBooked: false,
    ),

    // Wed 02
    ClassItem(
      id: 'CLS-20261202-1900',
      dayKey: '2026-12-02',
      timeAndDuration: '19:00 WIB • 60 min',
      title: 'Yin & Mobility Recovery',
      instructorAndRoom: 'Coach Maya • Sanctuary A',
      equipmentNote: 'Blocks & Strap',
      category: ClassCategory.yoga,
      spotsLeft: 6,
      isBooked: false,
    ),

    // Thu 03
    ClassItem(
      id: 'CLS-20261203-1800',
      dayKey: '2026-12-03',
      timeAndDuration: '18:00 WIB • 60 min',
      title: 'Boxing Technical Sparring',
      instructorAndRoom: 'Coach Reza • Combat Studio',
      equipmentNote: 'Gloves & Wraps',
      category: ClassCategory.martialArts,
      spotsLeft: 3,
      isBooked: false,
    ),

    // Fri 04
    ClassItem(
      id: 'CLS-20261204-1730',
      dayKey: '2026-12-04',
      timeAndDuration: '17:30 WIB • 50 min',
      title: 'Athletic Reformer Flow',
      instructorAndRoom: 'Coach Nadia • Studio B',
      equipmentNote: 'Mat & Reformer',
      category: ClassCategory.pilates,
      spotsLeft: 2,
      isBooked: false,
    ),

    // Sat 05
    ClassItem(
      id: 'CLS-20261205-0900',
      dayKey: '2026-12-05',
      timeAndDuration: '09:00 WIB • 60 min',
      title: 'Weekend Kettlebell Lab',
      instructorAndRoom: 'Coach Bima • Turf Lab',
      equipmentNote: 'Kettlebell & Sled',
      category: ClassCategory.strength,
      spotsLeft: 8,
      isBooked: false,
    ),

    // Sun 06
    ClassItem(
      id: 'CLS-20261206-1000',
      dayKey: '2026-12-06',
      timeAndDuration: '10:00 WIB • 60 min',
      title: 'Sunday Slow Flow Yoga',
      instructorAndRoom: 'Coach Maya • Sanctuary A',
      equipmentNote: 'All levels',
      category: ClassCategory.yoga,
      spotsLeft: 9,
      isBooked: false,
    ),
  ];
}

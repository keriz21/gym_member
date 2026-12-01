import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Active gym mode on the Home screen.
enum GymMode {
  classMode,
  fitnessMode,
}

/// Manages the selected gym mode on HomeScreen.
class HomeModeNotifier extends Notifier<GymMode> {
  @override
  GymMode build() => GymMode.classMode;

  void setMode(GymMode mode) {
    state = mode;
  }
}

final homeModeProvider = NotifierProvider<HomeModeNotifier, GymMode>(
  HomeModeNotifier.new,
);

/// Active bottom navigation tab index (0: Home, 1: Classes, 3: Fitness, 4: History).
class SelectedNavIndexNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void select(int index) {
    state = index;
  }
}

final selectedNavIndexProvider = NotifierProvider<SelectedNavIndexNotifier, int>(
  SelectedNavIndexNotifier.new,
);

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_member/core/constants/app_constants.dart';
import 'package:gym_member/core/theme/app_colors.dart';
import 'package:gym_member/core/theme/app_typography.dart';
import 'package:gym_member/features/fitness/domain/fitness_models.dart';
import 'package:gym_member/features/fitness/presentation/providers/fitness_provider.dart';
import 'package:gym_member/features/qr_access/presentation/providers/qr_access_provider.dart';
import 'package:gym_member/features/qr_access/presentation/screens/qr_access_screen.dart';
import 'package:material_ui/material_ui.dart';

/// Fitness / Open Gym Hub with Live Floor Status, Explore, and Equipment.
class FitnessOpenGymScreen extends ConsumerWidget {
  const FitnessOpenGymScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(fitnessProvider);
    final notifier = ref.read(fitnessProvider.notifier);

    return Column(
      children: [
        const _FitnessHeader(),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.pageMargin,
              vertical: AppConstants.gutterLg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _LiveFloorStatusStrip(
                  onTapQr: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        fullscreenDialog: true,
                        builder: (_) => const QrAccessScreen(
                          initialEntryMode: QrEntryMode.fitness,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: AppConstants.gutterLg),
                _FitnessSubTabSwitcher(
                  activeSubTab: state.activeSubTab,
                  onChanged: notifier.setSubTab,
                ),
                const SizedBox(height: AppConstants.gutterLg),
                AnimatedSwitcher(
                  duration: AppConstants.fastMotion,
                  child: state.activeSubTab == FitnessSubTab.explore
                      ? _ExplorePanel(
                          key: const ValueKey('explore-panel'),
                          selectedMuscle: state.selectedMuscle,
                          exercises: state.filteredExercises,
                          onMuscleSelected: notifier.setMuscleGroup,
                          onResetFilter: notifier.resetMuscleFilter,
                        )
                      : _EquipmentPanel(
                          key: const ValueKey('equipment-panel'),
                          equipment: state.equipment,
                        ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _FitnessHeader extends StatelessWidget {
  const _FitnessHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(color: AppColors.outlineVariant),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.pageMargin,
            vertical: AppConstants.gutterLg,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Open Gym', style: AppTypography.headlineMd),
                  const SizedBox(height: AppConstants.gutterXs),
                  Text(
                    'Senopati Floor • Free Entry',
                    style: AppTypography.bodySm,
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.gutterMd,
                  vertical: AppConstants.gutterXs,
                ),
                decoration: BoxDecoration(
                  color: AppColors.successContainer,
                  borderRadius: BorderRadius.circular(AppConstants.radiusFull),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: AppConstants.gutterXs),
                    Text(
                      'Open Now',
                      style: AppTypography.labelSm.copyWith(
                        color: AppColors.onSuccessContainer,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LiveFloorStatusStrip extends StatelessWidget {
  const _LiveFloorStatusStrip({required this.onTapQr});

  final VoidCallback onTapQr;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.gutterLg,
        vertical: AppConstants.gutterMd,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                const Icon(
                  Icons.groups_outlined,
                  size: 20,
                  color: AppColors.primary,
                ),
                const SizedBox(width: AppConstants.gutterMd),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '24 / 60 active',
                        style: AppTypography.titleSm.copyWith(
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Moderate • 06:00–22:00 WIB',
                        style: AppTypography.bodySm.copyWith(
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppConstants.gutterMd),
          GestureDetector(
            onTap: onTapQr,
            child: Text(
              'Tap QR',
              style: AppTypography.labelMd.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FitnessSubTabSwitcher extends StatelessWidget {
  const _FitnessSubTabSwitcher({
    required this.activeSubTab,
    required this.onChanged,
  });

  final FitnessSubTab activeSubTab;
  final ValueChanged<FitnessSubTab> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.gutterXs),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        children: [
          for (var i = 0; i < FitnessSubTab.values.length; i++) ...[
            Expanded(
              child: GestureDetector(
                onTap: () => onChanged(FitnessSubTab.values[i]),
                child: AnimatedContainer(
                  duration: AppConstants.fastMotion,
                  constraints: const BoxConstraints(minHeight: 40),
                  decoration: BoxDecoration(
                    color: FitnessSubTab.values[i] == activeSubTab
                        ? AppColors.primary
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    FitnessSubTab.values[i].label,
                    style: AppTypography.labelMd.copyWith(
                      color: FitnessSubTab.values[i] == activeSubTab
                          ? AppColors.onPrimary
                          : AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),
            if (i == 0) const SizedBox(width: AppConstants.gutterXs),
          ],
        ],
      ),
    );
  }
}

class _ExplorePanel extends StatelessWidget {
  const _ExplorePanel({
    super.key,
    required this.selectedMuscle,
    required this.exercises,
    required this.onMuscleSelected,
    required this.onResetFilter,
  });

  final MuscleGroup selectedMuscle;
  final List<ExerciseItem> exercises;
  final ValueChanged<MuscleGroup> onMuscleSelected;
  final VoidCallback onResetFilter;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (var i = 0; i < MuscleGroup.values.length; i++) ...[
                _MuscleFilterChip(
                  label: MuscleGroup.values[i].label,
                  isSelected: MuscleGroup.values[i] == selectedMuscle,
                  onTap: () => onMuscleSelected(MuscleGroup.values[i]),
                ),
                if (i < MuscleGroup.values.length - 1)
                  const SizedBox(width: AppConstants.gutterXs),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppConstants.gutterLg),
        if (exercises.isEmpty)
          Container(
            padding: const EdgeInsets.all(AppConstants.gutterXl),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(AppConstants.radiusLg),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            child: Column(
              children: [
                Text('No exercises found', style: AppTypography.titleSm),
                const SizedBox(height: AppConstants.gutterSm),
                TextButton(
                  onPressed: onResetFilter,
                  child: Text(
                    'Reset Filter',
                    style: AppTypography.labelMd.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          )
        else
          Column(
            children: [
              for (var i = 0; i < exercises.length; i++) ...[
                _ExerciseCard(item: exercises[i]),
                if (i < exercises.length - 1)
                  const SizedBox(height: AppConstants.gutterSm),
              ],
            ],
          ),
      ],
    );
  }
}

class _MuscleFilterChip extends StatelessWidget {
  const _MuscleFilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppConstants.fastMotion,
        constraints: const BoxConstraints(minHeight: 36),
        padding: const EdgeInsets.symmetric(horizontal: AppConstants.gutterMd),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppConstants.radiusFull),
          border: isSelected
              ? null
              : Border.all(color: AppColors.outlineVariant),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: AppTypography.labelSm.copyWith(
            color: isSelected
                ? AppColors.onPrimary
                : AppColors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _ExerciseCard extends StatelessWidget {
  const _ExerciseCard({required this.item});

  final ExerciseItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.gutterLg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: AppTypography.titleSm),
                const SizedBox(height: AppConstants.gutterXs),
                Text(item.targetAndEquipment, style: AppTypography.bodySm),
              ],
            ),
          ),
          const SizedBox(width: AppConstants.gutterMd),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.gutterSm,
              vertical: AppConstants.gutterXs,
            ),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppConstants.radiusFull),
            ),
            child: Text(
              item.mechanicTag,
              style: AppTypography.labelSm.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EquipmentPanel extends StatelessWidget {
  const _EquipmentPanel({
    super.key,
    required this.equipment,
  });

  final List<EquipmentItem> equipment;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < equipment.length; i++) ...[
          _EquipmentCard(item: equipment[i]),
          if (i < equipment.length - 1)
            const SizedBox(height: AppConstants.gutterSm),
        ],
      ],
    );
  }
}

class _EquipmentCard extends StatelessWidget {
  const _EquipmentCard({required this.item});

  final EquipmentItem item;

  @override
  Widget build(BuildContext context) {
    final bgColor = item.isPrimaryHighlight
        ? AppColors.primaryContainer
        : AppColors.successContainer;
    final fgColor = item.isPrimaryHighlight
        ? AppColors.onPrimaryContainer
        : AppColors.onSuccessContainer;

    return Container(
      padding: const EdgeInsets.all(AppConstants.gutterLg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: AppTypography.titleSm),
                const SizedBox(height: AppConstants.gutterXs),
                Text(item.zoneAndUnits, style: AppTypography.bodySm),
              ],
            ),
          ),
          const SizedBox(width: AppConstants.gutterMd),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.gutterSm,
              vertical: AppConstants.gutterXs,
            ),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(AppConstants.radiusFull),
            ),
            child: Text(
              item.availabilityLabel,
              style: AppTypography.labelSm.copyWith(color: fgColor),
            ),
          ),
        ],
      ),
    );
  }
}

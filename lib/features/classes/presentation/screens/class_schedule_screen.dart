import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_member/core/constants/app_constants.dart';
import 'package:gym_member/core/extensions/theme_extensions.dart';
import 'package:gym_member/core/theme/app_typography.dart';
import 'package:gym_member/features/classes/data/seed_classes.dart';
import 'package:gym_member/features/classes/domain/class_schedule.dart';
import 'package:gym_member/features/classes/presentation/providers/classes_provider.dart';
import 'package:material_ui/material_ui.dart';

/// Class Schedule screen with 7-day strip, category filters, and booking.
class ClassScheduleScreen extends ConsumerWidget {
  const ClassScheduleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(classesProvider);
    final notifier = ref.read(classesProvider.notifier);
    final filtered = state.filteredClasses;

    return Column(
      children: [
        _ScheduleHeader(remainingQuota: state.remainingQuota),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.pageMargin,
              vertical: AppConstants.gutterLg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _SevenDayDateStrip(
                  selectedDayKey: state.selectedDayKey,
                  onDaySelected: notifier.selectDay,
                ),
                const SizedBox(height: AppConstants.gutterLg),
                _CategoryFilterPills(
                  selectedCategory: state.selectedCategory,
                  onCategorySelected: notifier.selectCategory,
                ),
                const SizedBox(height: AppConstants.gutterLg),
                if (filtered.isEmpty)
                  _EmptyClassesState(onReset: notifier.resetCategory)
                else
                  Column(
                    children: [
                      for (var i = 0; i < filtered.length; i++) ...[
                        _ClassCard(
                          item: filtered[i],
                          onActionTap: () => notifier.toggleBooking(
                            filtered[i].id,
                          ),
                        ),
                        if (i < filtered.length - 1)
                          const SizedBox(height: AppConstants.gutterSm),
                      ],
                    ],
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ScheduleHeader extends StatelessWidget {
  const _ScheduleHeader({required this.remainingQuota});

  final int remainingQuota;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(
          bottom: BorderSide(color: colors.outlineVariant),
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
                  Text(
                    'Class Schedule',
                    style: AppTypography.headlineMd.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppConstants.gutterXs),
                  Text(
                    'November 2026 • Senopati',
                    style: AppTypography.bodySm.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              Text(
                '$remainingQuota left',
                style: AppTypography.monoSm.copyWith(color: colors.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SevenDayDateStrip extends StatelessWidget {
  const _SevenDayDateStrip({
    required this.selectedDayKey,
    required this.onDaySelected,
  });

  final String selectedDayKey;
  final ValueChanged<String> onDaySelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < SeedClasses.weekDays.length; i++) ...[
          Expanded(
            child: _DateStripButton(
              day: SeedClasses.weekDays[i],
              isSelected: SeedClasses.weekDays[i].key == selectedDayKey,
              onTap: () => onDaySelected(SeedClasses.weekDays[i].key),
            ),
          ),
          if (i < SeedClasses.weekDays.length - 1)
            const SizedBox(width: AppConstants.gutterXs),
        ],
      ],
    );
  }
}

class _DateStripButton extends StatelessWidget {
  const _DateStripButton({
    required this.day,
    required this.isSelected,
    required this.onTap,
  });

  final ScheduleDay day;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fg = isSelected ? colors.onPrimary : colors.onSurfaceVariant;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppConstants.fastMotion,
        padding: const EdgeInsets.symmetric(vertical: AppConstants.gutterSm),
        decoration: BoxDecoration(
          color: isSelected ? colors.primary : colors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          border: isSelected
              ? null
              : Border.all(color: colors.outlineVariant),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              day.dayLabel,
              style: AppTypography.labelSm.copyWith(color: fg),
            ),
            const SizedBox(height: 2),
            Text(
              day.dateNumber,
              style: AppTypography.monoSm.copyWith(color: fg),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryFilterPills extends StatelessWidget {
  const _CategoryFilterPills({
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final ClassCategory selectedCategory;
  final ValueChanged<ClassCategory> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < ClassCategory.values.length; i++) ...[
            _FilterChip(
              label: ClassCategory.values[i].label,
              isSelected: ClassCategory.values[i] == selectedCategory,
              onTap: () => onCategorySelected(ClassCategory.values[i]),
            ),
            if (i < ClassCategory.values.length - 1)
              const SizedBox(width: AppConstants.gutterSm),
          ],
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppConstants.fastMotion,
        constraints: const BoxConstraints(minHeight: 36),
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.gutterLg,
          vertical: AppConstants.gutterXs,
        ),
        decoration: BoxDecoration(
          color: isSelected ? colors.primary : colors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppConstants.radiusFull),
          border: isSelected
              ? null
              : Border.all(color: colors.outlineVariant),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: AppTypography.labelMd.copyWith(
            color: isSelected ? colors.onPrimary : colors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _ClassCard extends StatelessWidget {
  const _ClassCard({
    required this.item,
    required this.onActionTap,
  });

  final ClassItem item;
  final VoidCallback onActionTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.all(AppConstants.gutterLg),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.timeAndDuration,
                      style: AppTypography.monoSm.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppConstants.gutterXs),
                    Text(
                      item.title,
                      style: AppTypography.titleMd.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: AppConstants.gutterXs),
                    Text(
                      item.instructorAndRoom,
                      style: AppTypography.bodySm.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppConstants.gutterMd),
              _SpotsBadge(item: item),
            ],
          ),
          const SizedBox(height: AppConstants.gutterMd),
          const Divider(),
          const SizedBox(height: AppConstants.gutterSm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                item.equipmentNote,
                style: AppTypography.bodySm.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              _BookingActionButton(
                item: item,
                onTap: onActionTap,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SpotsBadge extends StatelessWidget {
  const _SpotsBadge({required this.item});

  final ClassItem item;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    if (item.isFull) {
      return Text(
        'Full',
        style: AppTypography.labelSm.copyWith(
          color: colors.onSurfaceVariant,
        ),
      );
    }

    if (item.isLowSpots && !item.isBooked) {
      return Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.gutterSm,
          vertical: AppConstants.gutterXs,
        ),
        decoration: BoxDecoration(
          color: context.warningContainerColor,
          borderRadius: BorderRadius.circular(AppConstants.radiusFull),
        ),
        child: Text(
          '${item.spotsLeft} spots left',
          style: AppTypography.labelSm.copyWith(
            color: context.onWarningContainerColor,
          ),
        ),
      );
    }

    return Text(
      '${item.spotsLeft} spots left',
      style: AppTypography.labelSm.copyWith(
        color: item.isLowSpots
            ? context.warningColor
            : colors.onSurfaceVariant,
      ),
    );
  }
}

class _BookingActionButton extends StatelessWidget {
  const _BookingActionButton({
    required this.item,
    required this.onTap,
  });

  final ClassItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    if (item.isFull) {
      return Container(
        constraints: const BoxConstraints(minHeight: 40),
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.gutterXl,
          vertical: AppConstants.gutterXs,
        ),
        decoration: BoxDecoration(
          color: colors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          border: Border.all(color: colors.outlineVariant),
        ),
        alignment: Alignment.center,
        child: Text(
          'Full',
          style: AppTypography.labelMd.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
      );
    }

    if (item.isBooked) {
      return Material(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          child: Container(
            constraints: const BoxConstraints(minHeight: 40),
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.gutterLg,
              vertical: AppConstants.gutterXs,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
              border: Border.all(color: colors.outlineVariant),
            ),
            alignment: Alignment.center,
            child: Text(
              'Booked',
              style: AppTypography.labelMd.copyWith(
                color: colors.onPrimaryContainer,
              ),
            ),
          ),
        ),
      );
    }

    return Material(
      color: colors.primary,
      borderRadius: BorderRadius.circular(AppConstants.radiusMd),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        child: Container(
          constraints: const BoxConstraints(minHeight: 40),
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.gutterXl,
            vertical: AppConstants.gutterXs,
          ),
          alignment: Alignment.center,
          child: Text(
            'Book',
            style: AppTypography.labelMd.copyWith(
              color: colors.onPrimary,
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyClassesState extends StatelessWidget {
  const _EmptyClassesState({required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.all(AppConstants.gutterXl),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        children: [
          Icon(
            Icons.event_busy_outlined,
            size: 32,
            color: colors.onSurfaceVariant,
          ),
          const SizedBox(height: AppConstants.gutterSm),
          Text(
            'No classes in this category',
            style: AppTypography.titleSm.copyWith(color: colors.onSurface),
          ),
          const SizedBox(height: AppConstants.gutterXs),
          Text(
            'Try selecting All disciplines for this date.',
            style: AppTypography.bodySm.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppConstants.gutterMd),
          TextButton(
            onPressed: onReset,
            child: Text(
              'Show All Classes',
              style: AppTypography.labelMd.copyWith(color: colors.primary),
            ),
          ),
        ],
      ),
    );
  }
}

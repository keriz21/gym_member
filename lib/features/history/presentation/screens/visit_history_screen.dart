import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_member/core/constants/app_constants.dart';
import 'package:gym_member/core/theme/app_colors.dart';
import 'package:gym_member/core/theme/app_typography.dart';
import 'package:gym_member/features/history/domain/check_in_record.dart';
import 'package:gym_member/features/history/presentation/providers/history_provider.dart';
import 'package:material_ui/material_ui.dart';

/// Visit History screen with monthly metrics, interactive calendar, and log.
class VisitHistoryScreen extends ConsumerWidget {
  const VisitHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(historyProvider);
    final notifier = ref.read(historyProvider.notifier);
    final visibleRecords = state.visibleRecords;

    return Column(
      children: [
        const _HistoryHeader(),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.pageMargin,
              vertical: AppConstants.gutterLg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _SummaryMetricRow(
                  monthlyVisits: state.monthlyVisits,
                  weeklyStreak: state.weeklyStreak,
                ),
                const SizedBox(height: AppConstants.gutterXl),
                _MonthlyCalendarCard(
                  monthlyVisits: state.monthlyVisits,
                  checkedInDays: state.checkedInDays,
                  selectedDay: state.selectedDay,
                  onDayTap: notifier.toggleDay,
                ),
                const SizedBox(height: AppConstants.gutterXl),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'RECENT CHECK-INS',
                      style: AppTypography.labelMd.copyWith(
                        color: AppColors.onSurfaceVariant,
                        letterSpacing: 0.8,
                      ),
                    ),
                    if (state.selectedDay != null)
                      GestureDetector(
                        onTap: notifier.clearSelection,
                        child: Text(
                          'Show All',
                          style: AppTypography.labelMd.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppConstants.gutterMd),
                if (visibleRecords.isEmpty)
                  _EmptyDateLog(
                    selectedDay: state.selectedDay!,
                    onShowAll: notifier.clearSelection,
                  )
                else
                  Column(
                    children: [
                      for (var i = 0; i < visibleRecords.length; i++) ...[
                        _CheckInLogCard(record: visibleRecords[i]),
                        if (i < visibleRecords.length - 1)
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

class _HistoryHeader extends StatelessWidget {
  const _HistoryHeader();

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
                  Text('Visit History', style: AppTypography.headlineMd),
                  const SizedBox(height: AppConstants.gutterXs),
                  Text(
                    'Consistency & studio check-ins',
                    style: AppTypography.bodySm,
                  ),
                ],
              ),
              const Icon(
                Icons.insights,
                size: 22,
                color: AppColors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryMetricRow extends StatelessWidget {
  const _SummaryMetricRow({
    required this.monthlyVisits,
    required this.weeklyStreak,
  });

  final int monthlyVisits;
  final int weeklyStreak;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _MetricCard(
              label: 'This Month',
              value: '$monthlyVisits Visits',
              icon: Icons.event_available_outlined,
            ),
          ),
          const SizedBox(width: AppConstants.gutterMd),
          Expanded(
            child: _MetricCard(
              label: 'Consistency',
              value: '$weeklyStreak-Week Streak',
              icon: Icons.local_fire_department_outlined,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.gutterLg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: AppTypography.labelSm.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              Icon(icon, size: 20, color: AppColors.primary),
            ],
          ),
          const SizedBox(height: AppConstants.gutterMd),
          Text(
            value,
            style: AppTypography.headlineSm.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthlyCalendarCard extends StatelessWidget {
  const _MonthlyCalendarCard({
    required this.monthlyVisits,
    required this.checkedInDays,
    required this.selectedDay,
    required this.onDayTap,
  });

  final int monthlyVisits;
  final Set<int> checkedInDays;
  final int? selectedDay;
  final ValueChanged<int> onDayTap;

  static const List<String> _weekdays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  static const int _leadingEmptyDays = 6; // Nov 1, 2026 is Sunday.
  static const int _totalDays = 30;

  @override
  Widget build(BuildContext context) {
    final totalCells = _leadingEmptyDays + _totalDays;

    return Container(
      padding: const EdgeInsets.all(AppConstants.gutterLg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('November 2026', style: AppTypography.titleMd),
              Text(
                '$monthlyVisits check-ins',
                style: AppTypography.labelSm.copyWith(color: AppColors.primary),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.gutterMd),
          Row(
            children: [
              for (final label in _weekdays)
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppConstants.gutterXs,
                      ),
                      child: Text(
                        label,
                        style: AppTypography.labelSm.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppConstants.gutterXs),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: totalCells,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: AppConstants.gutterXs,
              crossAxisSpacing: AppConstants.gutterXs,
              childAspectRatio: 1.1,
            ),
            itemBuilder: (context, index) {
              if (index < _leadingEmptyDays) {
                return const SizedBox.shrink();
              }
              final day = index - _leadingEmptyDays + 1;
              final hasCheckIn = checkedInDays.contains(day);
              final isSelected = selectedDay == day;

              return _CalendarDayCell(
                day: day,
                hasCheckIn: hasCheckIn,
                isSelected: isSelected,
                onTap: () => onDayTap(day),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CalendarDayCell extends StatelessWidget {
  const _CalendarDayCell({
    required this.day,
    required this.hasCheckIn,
    required this.isSelected,
    required this.onTap,
  });

  final int day;
  final bool hasCheckIn;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textColor = isSelected
        ? AppColors.onPrimary
        : (hasCheckIn ? AppColors.onSurface : AppColors.onSurfaceVariant);

    final dotColor = isSelected
        ? AppColors.onPrimary
        : (hasCheckIn ? AppColors.primary : Colors.transparent);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppConstants.fastMotion,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$day',
              style: AppTypography.monoSm.copyWith(color: textColor),
            ),
            const SizedBox(height: 2),
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CheckInLogCard extends StatelessWidget {
  const _CheckInLogCard({required this.record});

  final CheckInRecord record;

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
                Text(
                  record.dateAndTimeLabel,
                  style: AppTypography.monoSm.copyWith(
                    color: record.isToday
                        ? AppColors.primary
                        : AppColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppConstants.gutterXs),
                Text(record.title, style: AppTypography.titleSm),
              ],
            ),
          ),
          const Icon(
            Icons.check_circle,
            size: 20,
            color: AppColors.success,
          ),
        ],
      ),
    );
  }
}

class _EmptyDateLog extends StatelessWidget {
  const _EmptyDateLog({
    required this.selectedDay,
    required this.onShowAll,
  });

  final int selectedDay;
  final VoidCallback onShowAll;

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
          Text(
            'No check-in logged on Nov $selectedDay',
            style: AppTypography.bodySm,
          ),
          TextButton(
            onPressed: onShowAll,
            child: Text(
              'Show All',
              style: AppTypography.labelMd.copyWith(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_helpers.dart';
import '../../../../core/widgets/app_filter_chip.dart';
import '../../domain/class_update.dart';

/// "‹  30 Nov – 6 Dec  ›" with a Today shortcut below.
class WeekHeader extends StatelessWidget {
  const WeekHeader({
    super.key,
    required this.weekStart,
    required this.onPrevious,
    required this.onNext,
    required this.onToday,
  });

  final DateTime weekStart;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onToday;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: onPrevious,
              tooltip: AppStrings.previousWeek,
              icon: const Icon(Icons.chevron_left),
            ),
            Text(
              DateHelpers.weekRange(weekStart),
              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
            ),
            IconButton(
              onPressed: onNext,
              tooltip: AppStrings.nextWeek,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
        Material(
          color: AppColors.tint,
          shape: const StadiumBorder(),
          child: InkWell(
            customBorder: const StadiumBorder(),
            onTap: onToday,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              child: Text(
                AppStrings.today,
                style: textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Seven day cells (Mon to Sun). A dot marks days that have updates.
class DayStrip extends StatelessWidget {
  const DayStrip({
    super.key,
    required this.weekStart,
    required this.daysWithUpdates,
    required this.onDayTap,
  });

  final DateTime weekStart;
  final Set<DateTime> daysWithUpdates;
  final ValueChanged<DateTime> onDayTap;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    return Row(
      children: [
        for (var i = 0; i < 7; i++)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: _DayCell(
                day: DateHelpers.addDays(weekStart, i),
                isToday: DateHelpers.isSameDay(
                  DateHelpers.addDays(weekStart, i),
                  today,
                ),
                hasUpdates: daysWithUpdates.contains(
                  DateHelpers.addDays(weekStart, i),
                ),
                onTap: onDayTap,
              ),
            ),
          ),
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.isToday,
    required this.hasUpdates,
    required this.onTap,
  });

  final DateTime day;
  final bool isToday;
  final bool hasUpdates;
  final ValueChanged<DateTime> onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final fg = isToday ? AppColors.background : AppColors.textMain;
    final muted = isToday ? AppColors.tint : AppColors.textMuted;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(color: isToday ? AppColors.primary : AppColors.divider),
    );

    return Material(
      color: isToday ? AppColors.primary : AppColors.surfaceSoft,
      shape: shape,
      child: InkWell(
        customBorder: shape,
        onTap: () => onTap(day),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            children: [
              Text(
                DateHelpers.weekdayShort(day),
                style: textTheme.labelSmall?.copyWith(color: muted),
              ),
              Text(
                DateHelpers.dayNumber(day),
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: fg,
                ),
              ),
              const SizedBox(height: 3),
              Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: hasUpdates ? muted : Colors.transparent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "All, Quiz, Assignment, Presentation, Notice".
class TypeFilterChips extends StatelessWidget {
  const TypeFilterChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final UpdateType? selected;
  final ValueChanged<UpdateType?> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          AppFilterChip(
            label: AppStrings.filterAll,
            selected: selected == null,
            onTap: () => onSelected(null),
          ),
          for (final type in UpdateType.values) ...[
            const SizedBox(width: 8),
            AppFilterChip(
              label: type.label,
              selected: selected == type,
              onTap: () => onSelected(type),
            ),
          ],
        ],
      ),
    );
  }
}

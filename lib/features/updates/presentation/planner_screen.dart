import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/date_helpers.dart';
import '../../../core/widgets/app_filter_chip.dart';
import '../../../core/widgets/async_states.dart';
import '../../../core/widgets/responsive_center.dart';
import '../../auth/presentation/require_sign_in.dart';
import '../../auth/presentation/session_provider.dart';
import '../../auth/presentation/widgets/account_avatar.dart';
import '../domain/class_update.dart';
import '../domain/update_filters.dart';
import 'done_providers.dart';
import 'updates_providers.dart';
import 'widgets/planner_header.dart';
import 'widgets/update_row.dart';

/// Screen 3 in design/index.html: the weekly planner.
class PlannerScreen extends ConsumerStatefulWidget {
  const PlannerScreen({super.key});

  @override
  ConsumerState<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends ConsumerState<PlannerScreen> {
  final Map<DateTime, GlobalKey> _dayKeys = {};

  void _scrollToDay(DateTime day) {
    final target = _dayKeys[day]?.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final weekStart = ref.watch(selectedWeekProvider);
    final typeFilter = ref.watch(typeFilterProvider);
    final subjectFilter = ref.watch(subjectFilterProvider);
    final updates = ref.watch(weekUpdatesProvider);
    final isGuest = ref.watch(sessionProvider) == null;

    final daysWithUpdates = updates.when(
      data: (list) => {for (final u in list) DateHelpers.dateOnly(u.dueDate)},
      loading: () => <DateTime>{},
      error: (error, stack) => <DateTime>{},
    );

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ResponsiveCenter(
          maxWidth: 720,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        AppStrings.plannerTitle,
                        style: textTheme.headlineSmall?.copyWith(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const AccountAvatar(),
                  ],
                ),
                const SizedBox(height: 4),
                WeekHeader(
                  weekStart: weekStart,
                  onPrevious: () =>
                      ref.read(selectedWeekProvider.notifier).previous(),
                  onNext: () => ref.read(selectedWeekProvider.notifier).next(),
                  onToday: () => ref.read(selectedWeekProvider.notifier).today(),
                ),
                const SizedBox(height: 12),
                DayStrip(
                  weekStart: weekStart,
                  daysWithUpdates: daysWithUpdates,
                  onDayTap: _scrollToDay,
                ),
                const SizedBox(height: 12),
                TypeFilterChips(
                  selected: typeFilter,
                  onSelected: (type) =>
                      ref.read(typeFilterProvider.notifier).select(type),
                ),
                if (subjectFilter != null) ...[
                  const SizedBox(height: 8),
                  AppFilterChip(
                    label: '${AppStrings.subjectFilterPrefix}: $subjectFilter ×',
                    selected: true,
                    onTap: () =>
                        ref.read(subjectFilterProvider.notifier).select(null),
                  ),
                ],
                if (isGuest) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.tint,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(AppStrings.guestBanner, style: textTheme.bodySmall),
                  ),
                ],
                const SizedBox(height: 4),
                Expanded(
                  child: updates.when(
                    loading: () => const SingleChildScrollView(
                      padding: EdgeInsets.only(top: 16),
                      child: ListSkeleton(),
                    ),
                    error: (error, stack) => ErrorState(
                      message: AppStrings.errorTitle,
                      retryLabel: AppStrings.tryAgain,
                      onRetry: () => ref.invalidate(updatesStreamProvider),
                    ),
                    data: _buildList,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildList(List<ClassUpdate> list) {
    if (list.isEmpty) {
      return EmptyState(
        title: AppStrings.emptyTitle,
        message: AppStrings.emptyMessage,
        actionLabel: AppStrings.addAnUpdate,
        onAction: () =>
            requireSignIn(context, ref, () => context.push(AppRoutes.add)),
      );
    }

    final done = ref.watch(doneIdsProvider);
    final today = DateTime.now();
    final groups = UpdateFilters.groupByDay(list);
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        for (final entry in groups.entries) ...[
          Padding(
            key: _dayKeys.putIfAbsent(entry.key, () => GlobalKey()),
            padding: const EdgeInsets.only(top: 16, bottom: 8),
            child: Text(
              DateHelpers.dayHeader(entry.key, today),
              style: textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: DateHelpers.isSameDay(entry.key, today)
                    ? AppColors.textMain
                    : AppColors.textMuted,
              ),
            ),
          ),
          for (final update in entry.value)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: UpdateRow(
                update: update,
                isDone: done.contains(update.id),
                onTap: () => context.push(AppRoutes.details(update.id)),
              ),
            ),
        ],
      ],
    );
  }
}

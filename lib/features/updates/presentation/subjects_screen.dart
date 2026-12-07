import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/date_helpers.dart';
import '../../../core/widgets/async_states.dart';
import '../../../core/widgets/responsive_center.dart';
import '../../auth/presentation/widgets/account_avatar.dart';
import '../domain/update_filters.dart';
import 'updates_providers.dart';

/// Screen 6 in design/index.html: browse updates by subject.
class SubjectsScreen extends ConsumerWidget {
  const SubjectsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final subjects = ref.watch(subjectsProvider);
    final updates = ref.watch(updatesStreamProvider);
    final weekStart = ref.watch(selectedWeekProvider);

    void retry() {
      ref.invalidate(subjectsProvider);
      ref.invalidate(updatesStreamProvider);
    }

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
                        AppStrings.subjectsTitle,
                        style: textTheme.headlineSmall?.copyWith(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const AccountAvatar(),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  '${AppStrings.plannerTitle} · ${DateHelpers.weekRange(weekStart)}',
                  style: textTheme.bodySmall?.copyWith(color: AppColors.textMuted),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: subjects.when(
                    loading: () => const SingleChildScrollView(child: ListSkeleton()),
                    error: (error, stack) => ErrorState(
                      message: AppStrings.errorTitle,
                      retryLabel: AppStrings.tryAgain,
                      onRetry: retry,
                    ),
                    data: (names) => names.isEmpty
                        ? const Center(child: Text(AppStrings.noSubjects))
                        : updates.when(
                            loading: () =>
                                const SingleChildScrollView(child: ListSkeleton()),
                            error: (error, stack) => ErrorState(
                              message: AppStrings.errorTitle,
                              retryLabel: AppStrings.tryAgain,
                              onRetry: retry,
                            ),
                            data: (list) {
                              final inWeek = UpdateFilters.forWeek(
                                list,
                                weekStart: weekStart,
                              );
                              return ListView(
                                padding: const EdgeInsets.only(bottom: 24),
                                children: [
                                  for (final name in names)
                                    Padding(
                                      padding: const EdgeInsets.only(bottom: 8),
                                      child: _SubjectRow(
                                        name: name,
                                        count: inWeek
                                            .where((u) => u.subject == name)
                                            .length,
                                        onTap: () {
                                          ref
                                              .read(subjectFilterProvider.notifier)
                                              .select(name);
                                          context.go(AppRoutes.planner);
                                        },
                                      ),
                                    ),
                                ],
                              );
                            },
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SubjectRow extends StatelessWidget {
  const _SubjectRow({
    required this.name,
    required this.count,
    required this.onTap,
  });

  final String name;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
      side: const BorderSide(color: AppColors.divider),
    );

    return Material(
      color: AppColors.surface,
      shape: shape,
      child: InkWell(
        customBorder: shape,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  name,
                  style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.tint,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '$count',
                  style: textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(width: 6),
              const Icon(Icons.chevron_right, color: AppColors.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}

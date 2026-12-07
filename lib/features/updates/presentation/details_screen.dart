import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/date_helpers.dart';
import '../../../core/widgets/async_states.dart';
import '../../../core/widgets/responsive_center.dart';
import '../domain/class_update.dart';
import 'updates_providers.dart';
import 'widgets/update_row.dart';

/// Screen 5 in design/index.html: full details of one update.
/// Edit, delete and "mark as done" are added in Phase 2.3.
class DetailsScreen extends ConsumerWidget {
  const DetailsScreen({super.key, required this.updateId});

  final String updateId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final updates = ref.watch(updatesStreamProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        child: ResponsiveCenter(
          maxWidth: 720,
          child: updates.when(
            loading: () => const SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: ListSkeleton(count: 3),
            ),
            error: (error, stack) => ErrorState(
              message: AppStrings.errorTitle,
              retryLabel: AppStrings.tryAgain,
              onRetry: () => ref.invalidate(updatesStreamProvider),
            ),
            data: (list) {
              final matches = list.where((u) => u.id == updateId);
              if (matches.isEmpty) {
                return EmptyState(
                  title: AppStrings.notAvailableTitle,
                  message: AppStrings.notAvailableMessage,
                  actionLabel: AppStrings.backToPlanner,
                  onAction: () => context.go(AppRoutes.planner),
                );
              }
              return _DetailsBody(update: matches.first);
            },
          ),
        ),
      ),
    );
  }
}

class _DetailsBody extends StatelessWidget {
  const _DetailsBody({required this.update});

  final ClassUpdate update;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final details = update.details;
    final source = update.source;

    final rows = <Widget>[
      _InfoRow(
        label: AppStrings.dueLabel,
        value: DateHelpers.fullDate(update.dueDate),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
          decoration: BoxDecoration(
            color: AppColors.tint,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            DateHelpers.relativeDay(update.dueDate, DateTime.now()),
            style: textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ),
      if (details != null && details.isNotEmpty)
        _InfoRow(label: AppStrings.detailsLabel, value: details),
      if (source != null && source.isNotEmpty)
        _InfoRow(label: AppStrings.sourceLabel, value: source),
      _InfoRow(
        label: AppStrings.addedByLabel,
        value:
            '${update.addedByName} · ${DateHelpers.shortDate(update.createdAt)}',
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TypeChip(type: update.type),
          const SizedBox(height: 8),
          Text(
            update.title,
            style: textTheme.headlineSmall?.copyWith(
              fontSize: 26,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            update.subject,
            style: textTheme.bodyMedium?.copyWith(color: AppColors.textMuted),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.divider),
            ),
            child: Column(
              children: [
                for (var i = 0; i < rows.length; i++) ...[
                  if (i > 0) const Divider(height: 1, color: AppColors.divider),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: rows[i],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value, this.trailing});

  final String label;
  final String value;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: textTheme.labelSmall?.copyWith(color: AppColors.textMuted),
              ),
              const SizedBox(height: 2),
              Text(value, style: textTheme.bodyMedium),
            ],
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: 10), trailing!],
      ],
    );
  }
}

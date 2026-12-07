import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/date_helpers.dart';
import '../../../core/widgets/async_states.dart';
import '../../../core/widgets/responsive_center.dart';
import '../../auth/presentation/session_provider.dart';
import '../domain/class_update.dart';
import 'done_providers.dart';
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
    final session = ref.watch(sessionProvider);

    final current = updates.when<ClassUpdate?>(
      data: (list) {
        for (final u in list) {
          if (u.id == updateId) return u;
        }
        return null;
      },
      loading: () => null,
      error: (error, stack) => null,
    );
    // Only the student who added the update may edit or delete it.
    final owned = (current != null && session != null && current.addedByUid == session.uid)
        ? current
        : null;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        actions: [
          if (owned != null) ...[
            IconButton(
              onPressed: () => context.push(AppRoutes.edit(owned.id)),
              tooltip: AppStrings.editTooltip,
              icon: const Icon(Icons.edit_outlined),
            ),
            IconButton(
              onPressed: () => _confirmDelete(context, ref, owned),
              tooltip: AppStrings.deleteTooltip,
              icon: const Icon(Icons.delete_outline, color: AppColors.error),
            ),
          ],
        ],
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

Future<void> _confirmDelete(
  BuildContext context,
  WidgetRef ref,
  ClassUpdate update,
) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text(AppStrings.deleteTitle),
      content: const Text(AppStrings.deleteMessage),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text(AppStrings.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          style: TextButton.styleFrom(foregroundColor: AppColors.error),
          child: const Text(AppStrings.delete),
        ),
      ],
    ),
  );
  if (confirmed != true || !context.mounted) return;

  final repository = ref.read(updatesRepositoryProvider);
  final messenger = ScaffoldMessenger.of(context);
  try {
    await repository.deleteUpdate(update.id);
  } catch (error) {
    messenger.showSnackBar(const SnackBar(content: Text(AppStrings.deleteFailed)));
    return;
  }
  if (!context.mounted) return;
  context.pop();
  messenger.showSnackBar(
    SnackBar(
      content: const Text(AppStrings.updateDeleted),
      action: SnackBarAction(
        label: AppStrings.undo,
        onPressed: () => repository.saveUpdate(update),
      ),
    ),
  );
}

class _DetailsBody extends ConsumerWidget {
  const _DetailsBody({required this.update});

  final ClassUpdate update;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final details = update.details;
    final source = update.source;
    final isDone = ref.watch(doneIdsProvider).contains(update.id);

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
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () =>
                ref.read(doneIdsProvider.notifier).toggle(update.id),
            icon: Icon(isDone ? Icons.check_circle : Icons.check_circle_outline),
            label: Text(isDone ? AppStrings.markNotDone : AppStrings.markDone),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
              shape: const StadiumBorder(),
              foregroundColor: AppColors.primary,
              side: const BorderSide(color: AppColors.divider),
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

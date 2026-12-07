import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_helpers.dart';
import '../../domain/class_update.dart';

Color typeColor(UpdateType type) => switch (type) {
      UpdateType.quiz => AppColors.quiz,
      UpdateType.assignment => AppColors.assignment,
      UpdateType.presentation => AppColors.presentation,
      UpdateType.notice => AppColors.notice,
    };

/// Small coloured label. Always has text, so colour is never the only signal.
class TypeChip extends StatelessWidget {
  const TypeChip({super.key, required this.type});

  final UpdateType type;

  @override
  Widget build(BuildContext context) {
    final color = typeColor(type);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        type.label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

/// One update in the planner list.
class UpdateRow extends StatelessWidget {
  const UpdateRow({
    super.key,
    required this.update,
    required this.onTap,
    this.isDone = false,
  });

  final ClassUpdate update;
  final VoidCallback onTap;
  final bool isDone;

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
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      update.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        decoration: isDone ? TextDecoration.lineThrough : null,
                        color: isDone ? AppColors.textMuted : null,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${update.subject} · ${DateHelpers.time(update.dueDate)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              if (isDone) ...[
                const Icon(
                  Icons.check_circle,
                  size: 20,
                  color: AppColors.assignment,
                ),
                const SizedBox(width: 8),
              ],
              TypeChip(type: update.type),
            ],
          ),
        ),
      ),
    );
  }
}

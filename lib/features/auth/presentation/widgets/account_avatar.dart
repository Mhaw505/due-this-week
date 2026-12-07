import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../session_provider.dart';

/// Round avatar in the screen header. Opens a small account sheet.
class AccountAvatar extends ConsumerWidget {
  const AccountAvatar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(sessionProvider);
    final name = user?.name ?? '';
    final initial = user == null
        ? 'G'
        : (name.isEmpty ? '?' : name.substring(0, 1).toUpperCase());

    return Semantics(
      button: true,
      label: AppStrings.account,
      child: Material(
        color: AppColors.tint,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: () => _openSheet(context, ref),
          child: SizedBox(
            width: 40,
            height: 40,
            child: Center(
              child: Text(
                initial,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openSheet(BuildContext context, WidgetRef ref) {
    final user = ref.read(sessionProvider);
    final notifier = ref.read(sessionProvider.notifier);

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) {
        final textTheme = Theme.of(sheetContext).textTheme;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  user?.name ?? AppStrings.guestName,
                  style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  user == null ? AppStrings.browsingDemo : AppStrings.signedIn,
                  style: textTheme.bodyMedium?.copyWith(color: AppColors.textMuted),
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () {
                    Navigator.pop(sheetContext);
                    if (user == null) {
                      context.push(AppRoutes.signIn);
                    } else {
                      notifier.signOut();
                      context.go(AppRoutes.welcome);
                    }
                  },
                  child: Text(user == null ? AppStrings.signIn : AppStrings.signOut),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import 'session_provider.dart';

/// Runs [action] for signed-in students. Guests get the "sign in needed" sheet.
void requireSignIn(BuildContext context, WidgetRef ref, VoidCallback action) {
  if (ref.read(sessionProvider) != null) {
    action();
    return;
  }

  showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (sheetContext) => _GuestSheet(
      onSignIn: () {
        Navigator.pop(sheetContext);
        context.push(AppRoutes.signIn);
      },
      onNotNow: () => Navigator.pop(sheetContext),
    ),
  );
}

class _GuestSheet extends StatelessWidget {
  const _GuestSheet({required this.onSignIn, required this.onNotNow});

  final VoidCallback onSignIn;
  final VoidCallback onNotNow;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/logo.png', width: 90),
            const SizedBox(height: 8),
            Text(
              AppStrings.guestSheetTitle,
              style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Text(
              AppStrings.guestSheetMessage,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(color: AppColors.textMuted),
            ),
            const SizedBox(height: 20),
            FilledButton(onPressed: onSignIn, child: const Text(AppStrings.signIn)),
            TextButton(onPressed: onNotNow, child: const Text(AppStrings.notNow)),
          ],
        ),
      ),
    );
  }
}

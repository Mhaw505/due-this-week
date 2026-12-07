import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/auth/presentation/require_sign_in.dart';
import '../constants/app_strings.dart';
import '../router/app_routes.dart';
import '../theme/app_colors.dart';

/// Bottom navigation (Planner | + | Subjects) around the main screens.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onSubjects = location.startsWith(AppRoutes.subjects);

    return Scaffold(
      body: child,
      floatingActionButton: FloatingActionButton(
        onPressed: () =>
            requireSignIn(context, ref, () => context.push(AppRoutes.add)),
        tooltip: AppStrings.addUpdate,
        shape: const CircleBorder(),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.background,
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: AppColors.surface,
        shape: const CircularNotchedRectangle(),
        notchMargin: 6,
        child: Row(
          children: [
            Expanded(
              child: _NavItem(
                icon: Icons.calendar_month_outlined,
                label: AppStrings.navPlanner,
                selected: !onSubjects,
                onTap: () => context.go(AppRoutes.planner),
              ),
            ),
            const SizedBox(width: 72),
            Expanded(
              child: _NavItem(
                icon: Icons.grid_view_outlined,
                label: AppStrings.navSubjects,
                selected: onSubjects,
                onTap: () => context.go(AppRoutes.subjects),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.textMuted;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: color,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

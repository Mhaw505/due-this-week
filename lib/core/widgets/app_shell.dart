import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/auth/presentation/require_sign_in.dart';
import '../constants/app_strings.dart';
import '../router/app_routes.dart';
import '../theme/app_colors.dart';

/// Navigation around the main screens.
/// Phones: bottom bar with a centered + button. Wide screens: a side rail.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.location, required this.child});

  static const double wideBreakpoint = 600;

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onSubjects = location.startsWith(AppRoutes.subjects);

    void addUpdate() =>
        requireSignIn(context, ref, () => context.push(AppRoutes.add));
    void select(int index) =>
        context.go(index == 0 ? AppRoutes.planner : AppRoutes.subjects);

    Widget addButton({double? elevation}) => FloatingActionButton(
          onPressed: addUpdate,
          tooltip: AppStrings.addUpdate,
          elevation: elevation,
          shape: const CircleBorder(),
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.background,
          child: const Icon(Icons.add),
        );

    if (MediaQuery.sizeOf(context).width >= wideBreakpoint) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              backgroundColor: AppColors.surface,
              selectedIndex: onSubjects ? 1 : 0,
              onDestinationSelected: select,
              labelType: NavigationRailLabelType.all,
              leading: Padding(
                padding: const EdgeInsets.only(top: 12, bottom: 8),
                child: addButton(elevation: 1),
              ),
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.calendar_month_outlined),
                  label: Text(AppStrings.navPlanner),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.grid_view_outlined),
                  label: Text(AppStrings.navSubjects),
                ),
              ],
            ),
            const VerticalDivider(width: 1, color: AppColors.divider),
            Expanded(child: child),
          ],
        ),
      );
    }

    return Scaffold(
      body: child,
      floatingActionButton: addButton(),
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
                onTap: () => select(0),
              ),
            ),
            const SizedBox(width: 72),
            Expanded(
              child: _NavItem(
                icon: Icons.grid_view_outlined,
                label: AppStrings.navSubjects,
                selected: onSubjects,
                onTap: () => select(1),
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

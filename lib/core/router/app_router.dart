import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/auth_screen.dart';
import '../../features/auth/presentation/welcome_screen.dart';
import '../../features/updates/presentation/details_screen.dart';
import '../../features/updates/presentation/planner_screen.dart';
import '../../features/updates/presentation/subjects_screen.dart';
import '../../features/updates/presentation/update_form_screen.dart';
import '../widgets/app_shell.dart';
import 'app_routes.dart';

export 'app_routes.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.welcome,
  routes: [
    GoRoute(
      path: AppRoutes.welcome,
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: AppRoutes.signIn,
      builder: (context, state) => const AuthScreen(),
    ),
    // Screens with the bottom navigation bar.
    ShellRoute(
      builder: (context, state, child) =>
          AppShell(location: state.uri.path, child: child),
      routes: [
        GoRoute(
          path: AppRoutes.planner,
          builder: (context, state) => const PlannerScreen(),
        ),
        GoRoute(
          path: AppRoutes.subjects,
          builder: (context, state) => const SubjectsScreen(),
        ),
      ],
    ),
    // Full-screen pages pushed on top of the shell.
    GoRoute(
      path: AppRoutes.detailsPattern,
      builder: (context, state) =>
          DetailsScreen(updateId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: AppRoutes.add,
      builder: (context, state) => const UpdateFormScreen(),
    ),
    GoRoute(
      path: AppRoutes.editPattern,
      builder: (context, state) =>
          UpdateFormScreen(updateId: state.pathParameters['id']),
    ),
  ],
);

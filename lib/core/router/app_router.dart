import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/auth_screen.dart';
import '../../features/auth/presentation/welcome_screen.dart';
import '../widgets/placeholder_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const welcome = '/welcome';
  static const signIn = '/sign-in';
  static const planner = '/planner';
}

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
    // Temporary placeholder. Replaced in Phase 2.2.
    GoRoute(
      path: AppRoutes.planner,
      builder: (context, state) => const PlaceholderScreen(title: 'Planner'),
    ),
  ],
);

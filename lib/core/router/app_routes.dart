class AppRoutes {
  AppRoutes._();

  static const welcome = '/welcome';
  static const signIn = '/sign-in';
  static const planner = '/planner';
  static const subjects = '/subjects';
  static const add = '/add';
  static const detailsPattern = '/updates/:id';

  static String details(String id) => '/updates/$id';
}

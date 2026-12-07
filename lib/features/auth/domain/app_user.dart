/// The signed-in student. Guests have no AppUser (the session is null).
class AppUser {
  const AppUser({required this.uid, required this.name});

  final String uid;
  final String name;
}

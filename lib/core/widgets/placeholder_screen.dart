import 'package:material_ui/material_ui.dart';

/// Temporary screen. Delete it when every route has its real screen.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('$title: coming in the next step')),
    );
  }
}

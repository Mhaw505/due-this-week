import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:due_this_week/core/constants/app_strings.dart';
import 'package:due_this_week/features/auth/presentation/welcome_screen.dart';

void main() {
  testWidgets('Welcome screen shows the name and both buttons', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: WelcomeScreen()));

    expect(find.text(AppStrings.appName), findsOneWidget);
    expect(find.text(AppStrings.getStarted), findsOneWidget);
    expect(find.text(AppStrings.continueAsGuest), findsOneWidget);
  });
}

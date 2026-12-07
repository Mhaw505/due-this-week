import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:due_this_week/core/constants/app_strings.dart';
import 'package:due_this_week/features/auth/presentation/auth_screen.dart';

void main() {
  testWidgets('Empty create-account form shows validation messages',
      (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: AuthScreen())));

    final button = find.widgetWithText(FilledButton, AppStrings.createAccount);
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pump();

    expect(find.text(AppStrings.nameRequired), findsOneWidget);
    expect(find.text(AppStrings.emailRequired), findsOneWidget);
    expect(find.text(AppStrings.passwordRequired), findsOneWidget);
    expect(find.text(AppStrings.classCodeRequired), findsOneWidget);
  });

  testWidgets('Sign in mode hides the name and class code fields',
      (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: AuthScreen())));

    expect(find.text(AppStrings.classCodeLabel), findsOneWidget);

    await tester.tap(find.text(AppStrings.signIn));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.classCodeLabel), findsNothing);
    expect(find.text(AppStrings.nameLabel), findsNothing);
  });
}

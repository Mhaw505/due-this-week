import 'package:flutter_test/flutter_test.dart';

import 'package:due_this_week/core/constants/app_strings.dart';
import 'package:due_this_week/features/auth/domain/auth_validators.dart';

void main() {
  group('AuthValidators.name', () {
    test('rejects empty and too short names', () {
      expect(AuthValidators.name(null), AppStrings.nameRequired);
      expect(AuthValidators.name('   '), AppStrings.nameRequired);
      expect(AuthValidators.name('A'), AppStrings.nameTooShort);
    });

    test('accepts a normal name', () {
      expect(AuthValidators.name('Sara Ahmed'), isNull);
    });
  });

  group('AuthValidators.email', () {
    test('rejects empty and malformed emails', () {
      expect(AuthValidators.email(''), AppStrings.emailRequired);
      expect(AuthValidators.email('sara'), AppStrings.emailInvalid);
      expect(AuthValidators.email('sara@'), AppStrings.emailInvalid);
      expect(AuthValidators.email('sara@uni'), AppStrings.emailInvalid);
    });

    test('accepts a valid email', () {
      expect(AuthValidators.email('sara@university.edu'), isNull);
    });
  });

  group('AuthValidators.password', () {
    test('rejects empty and short passwords', () {
      expect(AuthValidators.password(''), AppStrings.passwordRequired);
      expect(AuthValidators.password('12345'), AppStrings.passwordTooShort);
    });

    test('accepts 6 or more characters', () {
      expect(AuthValidators.password('123456'), isNull);
    });
  });

  group('AuthValidators.classCode', () {
    test('rejects empty code', () {
      expect(AuthValidators.classCode(''), AppStrings.classCodeRequired);
      expect(AuthValidators.classCode('  '), AppStrings.classCodeRequired);
    });

    test('accepts a code', () {
      expect(AuthValidators.classCode('CS5-2026'), isNull);
    });
  });
}

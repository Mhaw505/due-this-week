import 'package:flutter_test/flutter_test.dart';

import 'package:due_this_week/core/constants/app_strings.dart';
import 'package:due_this_week/features/updates/domain/update_validators.dart';

void main() {
  group('UpdateValidators', () {
    test('title needs 3 to 80 characters', () {
      expect(UpdateValidators.title(''), AppStrings.titleRequired);
      expect(UpdateValidators.title('ab'), AppStrings.titleRequired);
      expect(UpdateValidators.title('Quiz'), isNull);
      expect(UpdateValidators.title('a' * 81), AppStrings.titleTooLong);
    });

    test('subject, date and time are required', () {
      expect(UpdateValidators.subject(''), AppStrings.subjectRequired);
      expect(UpdateValidators.dueDate(null), AppStrings.dateRequired);
      expect(UpdateValidators.dueTime('  '), AppStrings.timeRequired);
      expect(UpdateValidators.subject('Databases'), isNull);
    });

    test('details and source have length limits', () {
      expect(UpdateValidators.details(''), isNull);
      expect(UpdateValidators.details('a' * 501), AppStrings.detailsTooLong);
      expect(UpdateValidators.source('a' * 61), AppStrings.sourceTooLong);
      expect(UpdateValidators.source('Google Classroom'), isNull);
    });
  });
}

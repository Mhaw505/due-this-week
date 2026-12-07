import '../../../core/constants/app_strings.dart';

/// Form checks for the add / edit screen. Each returns a message, or null if fine.
class UpdateValidators {
  UpdateValidators._();

  static String? title(String? value) {
    final text = value?.trim() ?? '';
    if (text.length < 3) return AppStrings.titleRequired;
    if (text.length > 80) return AppStrings.titleTooLong;
    return null;
  }

  static String? subject(String? value) =>
      (value?.trim().isEmpty ?? true) ? AppStrings.subjectRequired : null;

  static String? dueDate(String? value) =>
      (value?.trim().isEmpty ?? true) ? AppStrings.dateRequired : null;

  static String? dueTime(String? value) =>
      (value?.trim().isEmpty ?? true) ? AppStrings.timeRequired : null;

  static String? details(String? value) =>
      (value?.trim().length ?? 0) > 500 ? AppStrings.detailsTooLong : null;

  static String? source(String? value) =>
      (value?.trim().length ?? 0) > 60 ? AppStrings.sourceTooLong : null;
}

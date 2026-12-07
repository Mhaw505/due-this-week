import '../../../core/constants/app_strings.dart';

/// Pure form checks. Each returns an error message, or null when the value is fine.
class AuthValidators {
  AuthValidators._();

  static final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String? name(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return AppStrings.nameRequired;
    if (text.length < 2) return AppStrings.nameTooShort;
    return null;
  }

  static String? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return AppStrings.emailRequired;
    if (!_emailPattern.hasMatch(text)) return AppStrings.emailInvalid;
    return null;
  }

  static String? password(String? value) {
    final text = value ?? '';
    if (text.isEmpty) return AppStrings.passwordRequired;
    if (text.length < 6) return AppStrings.passwordTooShort;
    return null;
  }

  static String? classCode(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return AppStrings.classCodeRequired;
    return null;
  }
}

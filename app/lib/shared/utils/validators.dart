import '../../core/constants/app_strings.dart';

class Validators {
  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return AppStrings.errorRequiredField;
    final r = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    if (!r.hasMatch(v)) return AppStrings.errorInvalidEmail;
    return null;
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return AppStrings.errorRequiredField;
    if (v.length < 6) return AppStrings.errorWeakPassword;
    return null;
  }

  static String? notEmpty(String? value) {
    if ((value ?? '').trim().isEmpty) return AppStrings.errorRequiredField;
    return null;
  }

  static String? confirmPassword(String? value, String original) {
    final v = value ?? '';
    if (v.isEmpty) return AppStrings.errorRequiredField;
    if (v != original) return AppStrings.errorPasswordMismatch;
    return null;
  }
}

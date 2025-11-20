import 'package:nas_iii/generated/l10n.dart';

class AppValidator {
  static String? validateName(String? value, {int min = 2, int max = 50}) {
    if (value == null || value.trim().isEmpty) return 'Please enter your name';
    if (value.trim().length < min) return 'Name must be at least $min characters';
    if (value.trim().length > max) return 'Name must be less than $max characters';
    if (value.startsWith(' ')) return 'Name should not start with a space';
    final regex = RegExp(r'^[a-zA-Z0-9 ]+$');
    if (!regex.hasMatch(value.trim())) return 'No special characters or emoji';
    return null;
  }

  static String? validatePassword(String? value, {int min = 6, int max = 25}) {
    if (value == null || value.isEmpty) return 'Please enter your password';
    if (value.length < min) return 'Password must be at least $min characters long';
    if (value.length > max) return 'Password cannot exceed $max characters';
    if (value.startsWith(' ')) return 'Password should not start with a space';
    final regex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@#\$%^&+=]).+$');
    if (!regex.hasMatch(value)) return 'Add uppercase, lowercase, digit & special char';
    return null;
  }

  static String? validateEmail(String? value, {int max = 30}) {
    if (value == null || value.trim().isEmpty) return S.current.pleaseEnterYourEmailAddress;
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,}$');
    if (!regex.hasMatch(value.trim())) return S.current.enterAValidEmailAddressEgNameexamplecom;
    if (value.trim().length > max) return S.current.emailCannotExceed(max);
    if (value.startsWith(' ')) return S.current.emailShouldNotStartWithASpace;
    return null;
  }

  static String? validateDOB(String? value) {
    if (value == null || value.trim().isEmpty) return 'Please select your date of birth';
    try {
      DateTime.parse(value);
    } catch (_) {
      return 'Invalid date format';
    }
    return null;
  }

  static String? validateMobile(String? value, {int min = 7, int max = 15}) {
    if (value == null || value.trim().isEmpty) return 'Please enter your mobile number';
    final regex = RegExp(r'^\d+$');
    if (!regex.hasMatch(value.trim())) return S.current.mobileNumberMustContainDigitsOnly;
    if (value.trim().length < min) return S.current.mobileNumberMustBeAtLeastMinDigitsLong(min);
    if (value.trim().length > max) return S.current.mobileNumberCannotExceedMaxDigits(max);
    if (value.startsWith(' ')) return S.current.mobileNumberShouldNotStartWithASpace;
    return null;
  }

  static String? validateAmount(String? value, {double? min, double? max}) {
    if (value == null || value.trim().isEmpty) return 'Please enter an amount';
    if (value.startsWith(' ')) return S.current.amountShouldNotStartWithASpace;
    final trimmed = value.trim();

    final regex = RegExp(r'^\d+(\.\d{1,2})?$');
    if (!regex.hasMatch(trimmed)) return S.current.pleaseEnterAValidNumericAmount;

    final doubleVal = double.tryParse(trimmed);
    if (doubleVal == null) return 'Invalid number';

    if (min != null && doubleVal < min) return 'Amount must be at least $min';
    if (max != null && doubleVal > max) return 'Amount cannot exceed $max';

    return null; // valid
  }

  static String? validateNotEmpty(String? value, {String? msg}) {
    final s = S.current;
    msg ??= s.thisFieldIsRequired;

    if (value == null || value.trim().isEmpty) {
      return msg;
    }
    if (value.startsWith(' ')) {
      return s.thisFieldShouldNotStartWithASpace;
    }
    if (value.endsWith(' ')) {
      return s.thisFieldShouldNotEndWithASpace;
    }
    return null;
  }
  static String? getEnglishNameValidation(String? value, {String name = "Value"}) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter $name.';
    }

    final trimmedValue = value.trim();

    // No leading/trailing space
    if (value != trimmedValue) {
      return '$name cannot start or end with a space.';
    }

    // Minimum and maximum length
    if (trimmedValue.length < 2) {
      return '$name must be at least 2 characters.';
    }
    // if (trimmedValue.length > 160) {
    //   return '$name cannot exceed 60 characters.';
    // }

    // Only English letters and single spaces allowed
    final regExp = RegExp(r'^[A-Za-z]+(?: [A-Za-z]+)*$');
    if (!regExp.hasMatch(trimmedValue)) {
      return 'Please enter a valid $name (letters and single spaces only).';
    }

    return null;
  }

}

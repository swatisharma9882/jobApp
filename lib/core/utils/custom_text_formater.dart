import 'package:flutter/services.dart';

class CustomInputFormatter extends TextInputFormatter {
  final bool allowLeadingSpace;
  final bool allowSpaces;
  final int? maxLength;
  final RegExp? allowedPattern;

  CustomInputFormatter({
    this.allowLeadingSpace = true,
    this.allowSpaces = true,
    this.maxLength,
    this.allowedPattern,
  });

  // @override
  // TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
  //   if (newValue.text.startsWith(' ')) {
  //     return oldValue;
  //   }
  //   return newValue;
  //
  //
  // }

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String text = newValue.text;

    // Leading space
    if (!allowLeadingSpace && text.startsWith(' ')) {
      return oldValue;
    }

    // Remove all spaces if not allowed
    if (!allowSpaces) {
      text = text.replaceAll(' ', '');
    }

    // Apply allowed pattern if provided
    if (allowedPattern != null) {
      text = text.split('').where((c) => allowedPattern!.hasMatch(c)).join();
    }

    // Apply max length
    if (maxLength != null && text.length > maxLength!) {
      text = text.substring(0, maxLength);
    }

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }


  /// Predefined static methods for common use cases
  static CustomInputFormatter noLeadingSpace({int? maxLength}) =>
      CustomInputFormatter(allowLeadingSpace: false, maxLength: maxLength);

  static CustomInputFormatter onlyNumbers({int? maxLength}) =>
      CustomInputFormatter(
        allowedPattern: RegExp(r'[0-9]'),
        maxLength: maxLength,
      );

  static CustomInputFormatter noSpaces({int? maxLength}) =>
      CustomInputFormatter(allowSpaces: false, maxLength: maxLength);

  static CustomInputFormatter textWithMaxLength(int maxLength) =>
      CustomInputFormatter(maxLength: maxLength);
}

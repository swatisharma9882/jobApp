import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';

class AppTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? hintText;
  final bool isPassword;
  final bool readOnly;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final Function(String)? onChanged;
  final int? maxLength;
  final VoidCallback? onTap;
  final bool required;
  final String? initialValue;
  final String? Function(String?)? validator;
  final RxBool? obscureTextRx;
  final VoidCallback? onToggleObscure;
  final int? maxLine;
  final Widget? prefix;
  final FocusNode? focusNode;
  final List<TextInputFormatter>? inputFormatter;

  const AppTextField({
    super.key,
    required this.label,
    required this.controller,
    this.hintText,
    this.isPassword = false,
    this.readOnly = false,
    this.suffixIcon,
    this.keyboardType,
    this.onChanged,
    this.maxLength,
    this.onTap,
    this.required = false,
    this.initialValue,
    this.validator,
    this.obscureTextRx,
    this.onToggleObscure,
    this.maxLine,
    this.prefix,
    this.inputFormatter,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    if (obscureTextRx != null) {
      return Obx(() => _buildField(context));
    } else {
      return _buildField(context);
    }
  }

  Widget _buildField(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: AppColors.textFieldColor,
            fontSize: SizeConfig.responsiveTextSize(19),
          ),
        ),
        SizedBox(height: 4),
        TextFormField(
          controller: controller,
          obscureText: obscureTextRx?.value ?? isPassword,
          readOnly: readOnly,
          focusNode: focusNode,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            letterSpacing: 1,
            overflow: TextOverflow.ellipsis,
            fontSize: SizeConfig.responsiveTextSize(17),
          ),
          onChanged: onChanged,
          maxLength: maxLength,
          keyboardType: keyboardType,
          onTap: onTap,
          maxLines: maxLine ?? 1,
          minLines: 1,
          validator: validator,
          // textInputAction: TextInputAction.done,
          scrollPhysics: ScrollPhysics(),
          // inputFormatters: inputFormatter ?? [CustomInputFormatter.noLeadingSpace()],
          inputFormatters: inputFormatter ?? [NoLeadingSpaceFormatter()],
          decoration: InputDecoration(
            isDense: true,
            hintText: hintText,
            hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.hintColor,
              fontSize: SizeConfig.responsiveTextSize(17),
            ),
            suffixIcon: isPassword
                ? GestureDetector(
                    onTap: onToggleObscure,
                    child: Icon(
                      size: 28,
                      obscureTextRx?.value ?? true ? Icons.visibility_off : Icons.visibility,
                      color: Colors.grey,
                    ),
                  )
                : suffixIcon,
            suffixIconConstraints: BoxConstraints(minHeight: 26, minWidth: 26),
            border: UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.textFieldColor, width: 2.0),
            ),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.textFieldColor, width: 2),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.textFieldColor, width: 2),
            ),
            errorText: required && (controller.text.isEmpty) ? 'Required' : null,
            floatingLabelStyle: const TextStyle(
              color: AppColors.textFieldColor,
              fontWeight: FontWeight.w500,
              fontSize: 17,
            ),
            prefixIcon: prefix,
            prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
            labelStyle: Theme.of(context).textTheme.titleLarge,
          ),
        ),
      ],
    );
  }
}

// class NoLeadingSpaceFormatter extends TextInputFormatter {
//   @override
//   TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
//     if (newValue.text.startsWith(' ')) {
//       return oldValue;
//     }
//     return newValue;
//   }
// }
class NoLeadingSpaceFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.startsWith(' ')) {
      return oldValue;
    }
    // Don't change text, so selection is already correct.
    return TextEditingValue(text: newValue.text, selection: newValue.selection);
  }
}

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';

class TermsCheckbox extends StatelessWidget {
  final RxBool value;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onTapLink;
  final String normalText;
  final String linkText;

  /// NEW:
  final bool showError;
  final String errorMessage;

  const TermsCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.onTapLink,
    this.normalText = 'I agree to the ',
    this.linkText = 'Terms and Conditions',
    this.showError = false,
    this.errorMessage = "Please accept Terms and Conditions",
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() {
              return SizedBox(
                width: 18,
                height: 18,
                child: Theme(
                  data: Theme.of(context).copyWith(
                    checkboxTheme: CheckboxThemeData(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
                      side: WidgetStateBorderSide.resolveWith(
                        (states) => BorderSide(color: AppColors.textFieldColor, width: 1.5),
                      ),
                      fillColor: WidgetStateProperty.resolveWith<Color>((states) {
                        if (states.contains(WidgetState.selected)) {
                          return AppColors.primary;
                        }
                        return Colors.transparent;
                      }),
                      checkColor: WidgetStateProperty.all<Color>(Colors.white),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                  child: Checkbox(value: value.value, onChanged: onChanged),
                ),
              );
            }),
            const SizedBox(width: 8),
            Expanded(
              child: RichText(
                text: TextSpan(
                  text: normalText,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: AppColors.textFieldColor,
                    fontSize: SizeConfig.getTextSize(13),
                  ),
                  children: [
                    TextSpan(text: " "),
                    TextSpan(
                      text: linkText,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppColors.barColor,
                        fontSize: SizeConfig.getTextSize(13),
                        decoration: TextDecoration.underline,
                      ),
                      recognizer: TapGestureRecognizer()..onTap = onTapLink,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        if (showError)
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 28),
            child: Text(
              errorMessage,
              style: TextStyle(color: Colors.red, fontSize: SizeConfig.getTextSize(12)),
            ),
          ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double width;
  final double height;
  final Color backgroundColor;
  final Color textColor;
  final double borderRadius;
  final TextStyle? textStyle;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.width = 357,
    this.height = 70,
    this.backgroundColor = AppColors.darkGreen,
    this.textColor = Colors.white,
    this.borderRadius = 30,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: SizeConfig.getWidth(width),
        height: SizeConfig.getHeight(height),
        child: ElevatedButton(
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(backgroundColor),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(borderRadius)),
            ),
          ),
          onPressed: onPressed,
          child: FittedBox(
            child: Text(
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              text,
              style:
                  textStyle ??
                  Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: textColor,
                    fontSize: SizeConfig.responsiveTextSize(18),
                  ),
            ),
          ),
        ),
      ),
    );
  }
}

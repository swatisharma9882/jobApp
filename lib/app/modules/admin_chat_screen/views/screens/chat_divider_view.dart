import 'package:flutter/material.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';

class DateDivider extends StatelessWidget {
  final String label;
  const DateDivider({required this.label, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 12,horizontal: SizeConfig.getWidth(28)),
      child: Row(
        children: [
          Expanded(child: Divider(thickness: 1,color: AppColors.lightGrey,)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(label, style: Theme.of(context).textTheme.bodySmall),
          ),
          Expanded(child: Divider(thickness: 1,color: AppColors.lightGrey,)),
        ],
      ),
    );
  }
}

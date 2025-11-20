import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:date_picker_plus/date_picker_plus.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/l10n.dart';

class CalendarDialog {
  static Future<DateTime?> show({
    required BuildContext context,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    String title = "",
  }) async {
    initialDate ??= DateTime.now();
    firstDate ??= DateTime(1900);
    lastDate ??= DateTime(2100);

    DateTime selectedDate = initialDate;

    final result = await Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontSize: SizeConfig.responsiveTextSize(16)),
              ),

              DatePicker(
                initialDate: initialDate,
                selectedDate: initialDate,
                minDate: firstDate,
                maxDate: lastDate,
                onDateSelected: (date) {
                  selectedDate = date;
                },
                leadingDateTextStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: SizeConfig.responsiveTextSize(16),
                  color: Theme.of(context).primaryColor,
                ),

                centerLeadingDate: true,
                daysOfTheWeekTextStyle: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontSize: SizeConfig.responsiveTextSize(12)),
                enabledCellsTextStyle: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontSize: SizeConfig.responsiveTextSize(14)),
                disabledCellsTextStyle: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontSize: SizeConfig.responsiveTextSize(14)),

                selectedCellDecoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).primaryColor,
                ),
              ),

              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                spacing: SizeConfig.getWidth(12),
                children: [
                  TextButton(
                    onPressed: () => Get.back(result: null),
                    style: TextButton.styleFrom(
                      backgroundColor: AppColors.white,
                      foregroundColor: Colors.black,
                      minimumSize: const Size(80, 40),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                    child: Text(S.of(context).cancel),
                  ),
                  TextButton(
                    onPressed: () => Get.back(result: selectedDate),
                    style: TextButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(80, 40),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                    child: Text(S.of(context).ok),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    return result as DateTime?;
  }
}

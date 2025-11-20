import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/user/near_by_jobs_screen/controllers/near_by_jobs_screen_controller.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/core/utils/validations_file.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/dialogs/genric_bottom_sheet.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';

class SortingBottomSheet {
  static Future<Map<String, dynamic>?> show() async {
    final result = await BottomSheetUtil.show<Map<String, dynamic>>(
      backgroundColor: AppColors.primary,
      isScrollControlled: true,
      height: SizeConfig.screenWidth > 800 ? Get.height * 0.5 : Get.height * 0.48,
      child: const _SortingFilterView(),
      dismissible: false,
    );
    return result;
  }
}

class _SortingFilterView extends GetView<NearByJobsScreenController> {
  const _SortingFilterView();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        spacing: SizeConfig.getHeight(8),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  S.of(context).sortBy,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.black,
                    fontSize: SizeConfig.responsiveTextSize(18),
                  ),
                ),
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: () => controller.resetFilters(),
                    child: Text(
                      S.of(context).reset,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.blue),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Get.back(),
                    splashRadius: 20,
                  ),
                ],
              ),
            ],
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                spacing: SizeConfig.getHeight(24),
                children: [
                  SizedBox(height: SizeConfig.getHeight(8)),
                  Obx(
                    () => DropdownButtonFormField<String>(
                      initialValue: controller.selectedRadiusLabel.value.isEmpty
                          ? null
                          : controller.selectedRadiusLabel.value,
                      decoration: InputDecoration(
                        labelText: S.of(context).distance,
                        labelStyle: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(color: AppColors.lightGrey),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                        // Set all borders the same color
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: AppColors.ultraLightGrey),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: AppColors.ultraLightGrey),
                        ),
                        disabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: AppColors.ultraLightGrey),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: AppColors.ultraLightGrey),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: AppColors.ultraLightGrey),
                        ),
                      ),
                      items: controller.nearByJobResponse.value?.radiusOptions
                          .map(
                            (radius) => DropdownMenuItem(
                              value: radius,
                              child: Text(
                                radius,
                                style: TextStyle(fontSize: SizeConfig.responsiveTextSize(16)),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) => controller.updateRadius(value ?? ''),
                      icon: Column(
                        children: [
                          const Icon(Icons.keyboard_arrow_up_outlined),
                          const Icon(Icons.keyboard_arrow_down_outlined),
                        ],
                      ),
                    ),
                  ),
                  TextFormField(
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10),
                    ],
                    controller: controller.minAmount,
                    keyboardType: TextInputType.number,
                    validator: (value) => AppValidator.validateAmount(value, max: 10000, min: 10),
                    decoration: InputDecoration(
                      labelText: S.of(context).minAmount,
                      labelStyle: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: SizeConfig.responsiveTextSize(14),

                      ),

                      filled: true,
                      fillColor: AppColors.white,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),

                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: AppColors.ultraLightGrey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: AppColors.ultraLightGrey),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.red),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.red),
                      ),
                    ),
                  ),

                  TextFormField(
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10),
                    ],
                    controller: controller.maxAmount,
                    keyboardType: TextInputType.number,
                    validator: (value) => AppValidator.validateAmount(value, max: 10000, min: 10),
                    decoration: InputDecoration(
                      labelText: S.of(context).maxAmount,
                      labelStyle: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: SizeConfig.responsiveTextSize(14),
                      ),

                      filled: true,
                      fillColor: AppColors.white,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: AppColors.ultraLightGrey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: AppColors.ultraLightGrey),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.red),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.red),
                      ),
                    ),
                  ),

                  CustomButton(
                    text: S.of(context).applyFilter,
                    onPressed: () {
                      Get.back();
                      controller.onFilterApply();
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

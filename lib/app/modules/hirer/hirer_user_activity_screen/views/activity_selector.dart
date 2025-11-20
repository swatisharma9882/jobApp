import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/assistance_profile_screen/views/screens/assistance_header.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/dialogs/genric_bottom_sheet.dart';
import 'package:nas_iii/app/modules/hirer/hirer_user_activity_screen/controllers/hirer_user_activity_screen_controller.dart';

class ActivitySelector {
  /// Shows bottom sheet to choose between User or Hirer activity
  static Future<String?> show({
    required String selectedActivity,
    required Function(String selected) onSelected,
  }) {
    return BottomSheetUtil.show<String>(
      backgroundColor: AppColors.primary,
      isScrollControlled: true,
      height:Get.height*0.29,
      dismissible: false,
      child: _ActivitySelectorView(onSelected: onSelected),
    );
  }
}

class _ActivitySelectorView extends GetView<HirerUserActivityScreenController> {
  final Function(String selected) onSelected;

  const _ActivitySelectorView({required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AssistanceHeader(
          height: SizeConfig.getHeight(80),
          greeting: S.of(context).selectActivity,
          textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Colors.white,
            fontSize: SizeConfig.getTextSize(16),
          ),
        ),
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(SizeConfig.getWidth(20)),
                topRight: Radius.circular(SizeConfig.getWidth(20)),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Obx(
              () => Column(
                spacing: SizeConfig.getHeight(12),
                children: [
                  Flexible(
                    child: _buildOptionTile(
                      context,
                      S.of(context).userActivity,
                      "user",
                      controller.currentActivity.value,
                    ),
                  ),
                  Flexible(
                    child: _buildOptionTile(
                      context,
                      S.of(context).hirerActivity,
                      "hirer",
                      controller.currentActivity.value,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOptionTile(BuildContext context, String title, String type, String selected) {
    final bool isSelected = selected == type;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          fontSize: SizeConfig.getTextSize(15),
          color: Colors.black87,
        ),
      ),
      trailing: isSelected
          ? Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
              child: const Icon(Icons.check, color: Colors.white, size: 16),
            )
          : null,
      onTap: () {
        onSelected(type);
        Get.back(result: type);
      },
    );
  }
}

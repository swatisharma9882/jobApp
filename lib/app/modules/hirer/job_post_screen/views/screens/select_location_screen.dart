import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/assistance_profile_screen/views/screens/assistance_header.dart';
import 'package:nas_iii/app/modules/hirer/job_post_screen/controllers/job_post_screen_controller.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_button.dart';

import '../../../map_screen/view/map_view.dart' show MapView;

class SelectLocationScreen extends GetView<JobPostScreenController> {
  const SelectLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        children: [
          AssistanceHeader(
            height: SizeConfig.getHeight(135),
            greeting: S.of(context).selectALocationOnTheMap,
            textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontSize: SizeConfig.getTextSize(18),
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  clipBehavior: Clip.hardEdge,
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
                  child: MapView(bottomPadding: SizeConfig.getHeight(120),),
                ),
                Positioned(
                  bottom: Platform.isIOS
                      ? SizeConfig.getHeight(26)
                      : SizeConfig.getHeight(22),
                  left: SizeConfig.getWidth(16),
                  right: SizeConfig.getWidth(16),
                  child: CustomButton(
                    text: S.of(context).confirm,
                    onPressed: () {
                      Get.back();
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

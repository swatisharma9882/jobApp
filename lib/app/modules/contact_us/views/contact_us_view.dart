import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/assistance_profile_screen/views/screens/assistance_header.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/assets.dart';
import 'package:nas_iii/generated/l10n.dart';
import '../controllers/contact_us_controller.dart';

class ContactUsView extends GetView<ContactUsController> {
  const ContactUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () {
          Get.toNamed(Routes.ADMIN_CHAT_SCREEN);
        },
        child: SvgPicture.asset(Assets.svgsMessageIcon),
      ),
      body: Column(
        children: [
          AssistanceHeader(
            height: SizeConfig.getHeight(135),
            greeting: S.current.contactUs,
            textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontSize: SizeConfig.getTextSize(18),
            ),
          ),

          Expanded(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                SizeConfig.getWidth(24),
                SizeConfig.getHeight(0),
                SizeConfig.getWidth(24),
                SizeConfig.getHeight(24),
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(SizeConfig.getWidth(20)),
                  topRight: Radius.circular(SizeConfig.getWidth(20)),
                ),
              ),
              child: ListView(
                children: [
                  Obx(
                    () => ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.sections.length,
                      itemBuilder: (context, index) {
                        final section = controller.sections[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                section.title,
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontSize: SizeConfig.responsiveTextSize(18),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                section.content,
                                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  fontSize: SizeConfig.responsiveTextSize(14),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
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

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:nas_iii/app/modules/admin_chat_screen/controllers/helper/chat_helper.dart';
import 'package:nas_iii/app/modules/admin_chat_screen/views/screens/chat_bubble_view.dart';
import 'package:nas_iii/app/modules/admin_chat_screen/views/screens/chat_divider_view.dart';
import 'package:nas_iii/app/modules/hirer/assistance_profile_screen/views/screens/assistance_header.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/core/utils/validations_file.dart';
import 'package:nas_iii/generated/assets.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/extension_files.dart';

import '../controllers/admin_chat_screen_controller.dart';

class AdminChatScreenView extends GetView<AdminChatScreenController> {
  const AdminChatScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.white,
        systemNavigationBarDividerColor: Colors.white,
        systemNavigationBarContrastEnforced: false,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: Column(
          children: [
            AssistanceHeader(
              height: SizeConfig.getHeight(135),
              greeting: S.of(context).chatWithAdmin,
              textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.white,
                fontSize: SizeConfig.responsiveTextSize(18),
              ),
            ),
            Expanded(
              child: Container(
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

                child: Column(

                  children: [
                    Expanded(
                      child: Obx(() {
                        final messages = controller.sampleMessages;
                        return ListView.builder(
                          controller: controller.scrollController,
                          reverse: false,
                          shrinkWrap: true,
                          itemCount: messages.length,
                          padding: EdgeInsets.symmetric(vertical: SizeConfig.getHeight(8)),
                          itemBuilder: (context, index) {
                            final msg = messages[index];

                            if (ChatHelper.shouldShowDateDivider(messages, index)) {
                              return Column(
                                children: [
                                  DateDivider(
                                    label: ChatHelper.getDateLabel(msg.createdAt ?? DateTime.now()),
                                  ),
                                  ChatBubble(
                                    message: msg.content ?? '',
                                    time: msg.createdAt?.toIso8601String().formatTimeToChat() ?? '',
                                    isSentByMe: msg.isSentByMe,
                                  ),
                                ],
                              );
                            } else {
                              return ChatBubble(
                                message: msg.content ?? '',
                                time: msg.createdAt?.toIso8601String().formatTimeToChat() ?? '',
                                isSentByMe: msg.isSentByMe,
                              );
                            }
                          },
                        );
                      }),
                    ),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.only(
                        left: SizeConfig.getWidth(23),
                        right: SizeConfig.getWidth(23),
                        bottom: SizeConfig.getHeight(24),
                        top: SizeConfig.getHeight(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Builder(
                            builder: (fieldContext) {
                              return TextFormField(
                                enableInteractiveSelection: true,
                                minLines: 1,
                                maxLines: 5,
                                onTap: () {
                                  Future.delayed(const Duration(milliseconds: 500), () {
                                    controller.scrollToBottom(delay: 50);
                                  });
                                },
                                focusNode: controller.messageFocusNode,
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: AppColors.darkGrey,
                                  fontSize: SizeConfig.responsiveTextSizeDiff(18),
                                ),
                                controller: controller.messageController,
                                validator: (value) => AppValidator.validateNotEmpty(value),
                                decoration: InputDecoration(
                                  hintText: S.of(context).yourMessage,
                                  hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.homeSubTextColor,
                                    fontSize: SizeConfig.responsiveTextSizeDiff(14),
                                  ),
                                  suffixIcon: GestureDetector(
                                    onTap: () {
                                      HapticFeedback.heavyImpact();
                                      controller.sendMessage();
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(12.0),
                                      child: SvgPicture.asset(
                                        Assets.svgsSendMessageIcon,
                                        width: 24,
                                        height: 24,
                                      ),
                                    ),
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 14,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                    borderSide: BorderSide(
                                      color: AppColors.chatTextBorderColor,
                                      width: 2,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                    borderSide: BorderSide(
                                      color: AppColors.chatTextBorderColor,
                                      width: 1,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                    borderSide: BorderSide(
                                      color: AppColors.chatTextBorderColor,
                                      width: 2,
                                    ),
                                  ),
                                ),

                                keyboardType: TextInputType.text,
                                // controller: controller.titleEditController,
                              );
                            },
                          ),
                        ],
                      ),
                    ),

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

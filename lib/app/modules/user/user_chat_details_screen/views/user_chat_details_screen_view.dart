import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:nas_iii/app/modules/admin_chat_screen/controllers/helper/chat_helper.dart';
import 'package:nas_iii/app/modules/admin_chat_screen/views/screens/chat_bubble_view.dart';
import 'package:nas_iii/app/modules/admin_chat_screen/views/screens/chat_divider_view.dart';
import 'package:nas_iii/app/modules/user/user_chat_details_screen/controllers/user_chat_details_screen_controller.dart';
import 'package:nas_iii/app/modules/user/user_chat_screen/views/screen/user_chat_header.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/domain/entities/enum/chat_event.dart';
import 'package:nas_iii/generated/assets.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_image_view.dart';
import 'package:nas_iii/presentation/widgets/extension_files.dart';

class UserChatDetailsScreenView extends GetView<UserChatDetailsScreenController> {
  const UserChatDetailsScreenView({super.key});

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
            UserChatHeader(
              height: SizeConfig.getHeight(135),
              greeting: S.of(context).chatWithAdmin,
              textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.white,
                fontSize: SizeConfig.responsiveTextSize(18),
              ),
              titleWidget: Row(
                spacing: SizeConfig.getWidth(12),
                children: [
                  CustomCachedImage(
                    imageUrl: controller.userImage.value,
                    isCircle: true,
                    width: SizeConfig.getHeight(48),
                    height: SizeConfig.getHeight(48),
                  ),
                  Text(
                    controller.userName.value,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: SizeConfig.responsiveTextSize(16),
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
              isActionButton: true,
              actionWidget: PopupMenuButton<ChatMenuAction>(
                icon: const Icon(Icons.more_horiz, color: Colors.white),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                color: Colors.white,
                onSelected: (value) {
                  switch (value) {
                    case ChatMenuAction.block:
                      controller.blockUser();
                      break;
                    case ChatMenuAction.unblock:
                      controller.unblockUser();
                      break;
                    case ChatMenuAction.clear:
                      controller.clearChat();
                      break;
                  }
                },
                itemBuilder: (context) => [
                  if (!controller.isUserBlocked.value)
                    PopupMenuItem<ChatMenuAction>(
                      value: ChatMenuAction.block,
                      child: Row(
                        children: [
                          const Icon(Icons.block, size: 20),
                          const SizedBox(width: 10),
                          Text(
                            S.of(context).blockUser,
                            style: Theme.of(
                              context,
                            ).textTheme.titleSmall?.copyWith(color: AppColors.darkGrey),
                          ),
                        ],
                      ),
                    ),
                  if (controller.isUserBlocked.value && controller.isBlockerByMe.value)
                    PopupMenuItem<ChatMenuAction>(
                      value: ChatMenuAction.unblock,
                      child: Row(
                        children: [
                          const Icon(Icons.lock_open, size: 20),
                          const SizedBox(width: 10),
                          Text(
                            S.of(context).unblockUser,
                            style: Theme.of(
                              context,
                            ).textTheme.titleSmall?.copyWith(color: AppColors.darkGrey),
                          ),
                        ],
                      ),
                    ),
                  PopupMenuItem<ChatMenuAction>(
                    value: ChatMenuAction.clear,
                    child: Row(
                      children: [
                        const Icon(Icons.delete_outline, size: 20),
                        const SizedBox(width: 10),
                        Text(
                          S.of(context).deleteChat,
                          style: Theme.of(
                            context,
                          ).textTheme.titleSmall?.copyWith(color: AppColors.darkGrey),
                        ),
                      ],
                    ),
                  ),
                ],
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
                        if (messages.isEmpty) {
                          return Center(
                            child: Text(
                              S.of(context).noMessagesYet,
                              style: Theme.of(
                                context,
                              ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
                            ),
                          );
                        }

                        return RepaintBoundary(
                          child: ListView.builder(
                            controller: controller.scrollController,
                            reverse: false,
                            shrinkWrap: true,
                            itemCount: messages.length,
                            padding: EdgeInsets.symmetric(vertical: SizeConfig.getHeight(8)),
                            itemBuilder: (context, index) {
                              final msg = messages[index];

                              if (ChatHelper.shouldShowDateDividerUser(messages, index)) {
                                return Column(
                                  children: [
                                    DateDivider(
                                      label: ChatHelper.getDateLabel(
                                        msg.timestamp ?? DateTime.now(),
                                      ),
                                    ),
                                    ChatBubble(
                                      message: msg.message ?? '',
                                      time:
                                          msg.timestamp?.toIso8601String().formatTimeToChat() ?? '',
                                      isSentByMe: msg.isSentByMe,
                                    ),
                                  ],
                                );
                              } else {
                                return ChatBubble(
                                  message: msg.message ?? '',
                                  time: msg.timestamp?.toIso8601String().formatTimeToChat() ?? '',
                                  isSentByMe: msg.isSentByMe,
                                );
                              }
                            },
                          ),
                        );
                      }),
                    ),
                    Obx(() {
                      if (controller.isUserBlocked.value && controller.isBlockerByMe.value) {
                        return Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            horizontal: SizeConfig.getWidth(23),
                            vertical: SizeConfig.getHeight(23),
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(SizeConfig.getWidth(20)),
                          ),
                          child: Column(
                            children: [
                              Text(
                                S.of(context).youCantSendMessagesToThisChatBecauseYouveBlocked,
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: AppColors.darkGrey,
                                  fontSize: SizeConfig.responsiveTextSizeDiff(15),
                                ),
                              ),
                              SizedBox(height: SizeConfig.getHeight(12)),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: SizeConfig.getWidth(20),
                                    vertical: SizeConfig.getHeight(10),
                                  ),
                                ),
                                onPressed: controller.unblockUser,
                                child: Text(
                                  S.of(context).unblock,
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: Colors.white,
                                    fontSize: SizeConfig.responsiveTextSizeDiff(16),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      } else if (controller.isUserBlocked.value &&
                          !controller.isBlockerByMe.value) {
                        return Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            horizontal: SizeConfig.getWidth(23),
                            vertical: SizeConfig.getHeight(23),
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(SizeConfig.getWidth(20)),
                          ),
                          child: Column(
                            children: [
                              Text(
                                S.of(context).youCantSendMessagesBecauseUserBlockedYou,
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: AppColors.deleteAccountColor,
                                  fontSize: SizeConfig.responsiveTextSizeDiff(15),
                                ),
                              ),
                            ],
                          ),
                        );
                      } else {
                        return Container(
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
                              TextFormField(
                                enableInteractiveSelection: true,
                                minLines: 1,
                                maxLines: 5,
                                onTap: () {
                                  Future.delayed(const Duration(milliseconds: 500), () {
                                    controller.scrollToBottom();
                                  });
                                },
                                focusNode: controller.messageFocusNode,
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: AppColors.darkGrey,
                                  fontSize: SizeConfig.responsiveTextSizeDiff(18),
                                ),
                                controller: controller.messageController,
                                decoration: InputDecoration(
                                  hintText: S.of(context).yourMessage,
                                  hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.homeSubTextColor,
                                    fontSize: SizeConfig.responsiveTextSizeDiff(14),
                                  ),
                                  suffixIcon: GestureDetector(
                                    behavior: HitTestBehavior.translucent,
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
                              ),
                            ],
                          ),
                        );
                      }
                    }),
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

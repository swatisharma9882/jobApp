import 'package:flutter/material.dart';
import 'package:nas_iii/app/modules/admin_chat_screen/views/screens/expandable_text.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/size_config.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  final String time;
  final bool isSentByMe;

  const ChatBubble({
    super.key,
    required this.message,
    required this.time,
    required this.isSentByMe,
  });

  @override
  Widget build(BuildContext context) {

    final textDirection = Directionality.of(context);
    final isRTL = textDirection == TextDirection.rtl;


    final bg = isSentByMe ? AppColors.chatSentMessageColor : AppColors.chatReceiveMessageColor;
    final align = isSentByMe ? CrossAxisAlignment.end : CrossAxisAlignment.start;

    final radius = BorderRadius.only(
      topLeft: Radius.circular(20),
      topRight: Radius.circular(20),
      // bottomLeft: isSentByMe ? Radius.circular(20) : Radius.circular(0),
      // bottomRight: isSentByMe ? Radius.circular(0) : Radius.circular(20),
      bottomLeft: (isSentByMe && !isRTL) || (!isSentByMe && isRTL)
          ? const Radius.circular(20)
          : const Radius.circular(0),
      bottomRight: (isSentByMe && isRTL) || (!isSentByMe && !isRTL)
          ? const Radius.circular(20)
          : const Radius.circular(0),
    );

    final bubbleAlignment = isSentByMe
        ? (isRTL ? Alignment.centerLeft : Alignment.centerRight)
        : (isRTL ? Alignment.centerRight : Alignment.centerLeft);
    return Align(
      alignment: bubbleAlignment,

      // alignment: isSentByMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.only(
          left: isSentByMe
              ? (isRTL ? SizeConfig.getWidth(18) : SizeConfig.getWidth(45))
              : (isRTL ? SizeConfig.getWidth(45) : SizeConfig.getWidth(18)),
          right: isSentByMe
              ? (isRTL ? SizeConfig.getWidth(45) : SizeConfig.getWidth(18))
              : (isRTL ? SizeConfig.getWidth(18) : SizeConfig.getWidth(45)),
          // left: isSentByMe ? SizeConfig.getWidth(12) : SizeConfig.getWidth(18),
          // right: isSentByMe ? SizeConfig.getWidth(18) : SizeConfig.getWidth(12),
        ),
        child: Column(
          crossAxisAlignment: align,
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: 4, horizontal: 12),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(color: bg, borderRadius: radius),
              child: Column(
                children: [
                  ExpandableMessageBox(
                    text: message,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.onSurface,
                      fontSize: SizeConfig.responsiveTextSize(14),
                    ),
                    isRTL: isRTL,
                  ),
                  // SelectableText(
                  //   message,
                  //   style: Theme.of(context).textTheme.bodyMedium?.copyWith(overflow: TextOverflow.ellipsis),
                  //   maxLines: 5,
                  //   minLines: 1,
                  //   scrollPhysics: const ClampingScrollPhysics(),
                  //   textAlign: isRTL ? TextAlign.right : TextAlign.left,
                  // ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                left: isSentByMe
                    ? (isRTL ? 16 : 0)
                    : (isRTL ? 0 : 16),
                right: isSentByMe
                    ? (isRTL ? 0 : 16)
                    : (isRTL ? 16 : 0),
              ),
              // padding: EdgeInsets.only(left: isSentByMe ? 0 : 16, right: isSentByMe ? 16 : 0),
              child: Text(
                time,
                textDirection: TextDirection.ltr,
                style: Theme.of(
                  context,
                ).textTheme.labelSmall!.copyWith(fontSize: SizeConfig.responsiveTextSize(12), color: Colors.grey[600],overflow: TextOverflow.ellipsis),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

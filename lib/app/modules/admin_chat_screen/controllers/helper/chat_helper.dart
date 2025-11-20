import 'package:nas_iii/data/model/response_model/user_chat_response/send_user_message_response.dart';

import '../../../../../data/model/response_model/admin_chat_response/chat_list_response.dart';

class ChatHelper {
  /// Check if a date divider should be shown
  // static bool shouldShowDateDivider(List<ChatMessage> messages, int index) {
  //   if (index == 0) return true;
  //
  //   final currentMessageDate = messages[index].createdAt;
  //   final previousMessageDate = messages[index - 1].createdAt;
  //
  //   return currentMessageDate?.year != previousMessageDate?.year ||
  //       currentMessageDate?.month != previousMessageDate?.month ||
  //       currentMessageDate?.day != previousMessageDate?.day;
  // }

  static bool shouldShowDateDivider(List<ChatMessage> messages, int index) {
    if (index == 0) {
      final today = DateTime.now();
      final firstMessageDate = messages[0].createdAt!;
      if (firstMessageDate.year == today.year &&
          firstMessageDate.month == today.month &&
          firstMessageDate.day == today.day) {
        return false; // skip divider for first message if it's today
      }
      return true;
    }

    final currentMessageDate = messages[index].createdAt;
    final previousMessageDate = messages[index - 1].createdAt;

    return currentMessageDate?.year != previousMessageDate?.year ||
        currentMessageDate?.month != previousMessageDate?.month ||
        currentMessageDate?.day != previousMessageDate?.day;
  }
  static bool shouldShowDateDividerUser(List<UserChatData> messages, int index) {
    if (index == 0) {
      final today = DateTime.now();
      final firstMessageDate = messages[0].timestamp!;
      if (firstMessageDate.year == today.year &&
          firstMessageDate.month == today.month &&
          firstMessageDate.day == today.day) {
        return false; // skip divider for first message if it's today
      }
      return true;
    }

    final currentMessageDate = messages[index].timestamp;
    final previousMessageDate = messages[index - 1].timestamp;

    return currentMessageDate?.year != previousMessageDate?.year ||
        currentMessageDate?.month != previousMessageDate?.month ||
        currentMessageDate?.day != previousMessageDate?.day;
  }

  /// Get a formatted date label
  static String getDateLabel(DateTime messageDate) {
    final now = DateTime.now();
    final messageDateOnly = DateTime(messageDate.year, messageDate.month, messageDate.day);
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    if (messageDateOnly == today) {
      return "Today";
    } else if (messageDateOnly == yesterday) {
      return "Yesterday";
    } else {
      return "${_monthName(messageDate.month)} ${messageDate.day}, ${messageDate.year}";
    }
  }

  /// Helper to convert month number to short name
  static String _monthName(int month) {
    const monthNames = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];
    return monthNames[month - 1];
  }
}

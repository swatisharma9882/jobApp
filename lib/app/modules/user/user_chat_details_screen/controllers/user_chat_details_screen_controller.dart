import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/app_logger.dart';
import 'package:nas_iii/core/utils/app_status.dart';
import 'package:nas_iii/core/utils/notification_service.dart';
import 'package:nas_iii/core/utils/socket_service.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/data/model/request_model/user_chat_request/block_unblock_user_request.dart';
import 'package:nas_iii/data/model/request_model/user_chat_request/get_user_chat_history.dart';
import 'package:nas_iii/data/model/request_model/user_chat_request/send_user_message_request.dart';
import 'package:nas_iii/data/model/response_model/admin_chat_response/event_model.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';
import 'package:nas_iii/data/model/response_model/user_chat_response/send_user_message_response.dart';
import 'package:nas_iii/data/model/response_model/user_chat_response/user_all_chat_history.dart';
import 'package:nas_iii/domain/repositories/user_chat_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

class UserChatDetailsScreenController extends GetxController {
  final userChatRepo = Get.find<UserChatRepository>();
  final RxString userId = ''.obs;
  final RxString userImage = ''.obs;
  final RxString userName = ''.obs;
  final RxBool isUserBlocked = false.obs;
  final RxBool isBlockerByMe = false.obs;
  final Rx<String> receiverId = Rx('');
  final Rx<String> chatId = Rx('');

  final Rx<bool> isLoading = Rx(false);

  final RxList<UserChatData> sampleMessages = RxList();

  final ScrollController scrollController = ScrollController();
  final Rxn<UserChatData> sendMessageResponse = Rxn();

  final TextEditingController messageController = TextEditingController();
  final FocusNode messageFocusNode = FocusNode();

  @override
  void onInit() {
    super.onInit();
    getArguments();
    setStatusBarTheme();
    _initialize();
    NotificationService().activeChatUserId.value = int.tryParse(receiverId.value) ?? -1;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _getChatHistory();
    });
    messageFocusNode.addListener(() {
      if (messageFocusNode.hasFocus) {
        scrollToBottom(animate: true);
      }
    });
  }

  Future<void> getArguments() async {
    final args = Get.arguments as Map<String, dynamic>;
    receiverId.value = args['id'];
    chatId.value = args['chat_id'];
    userName.value = args['name'];
    userImage.value = args['profileImage'];
    isUserBlocked.value = args["isBlocked"] ?? false;
    isBlockerByMe.value = args["isBlockerByMe"] ?? false;
  }

  void setStatusBarTheme() {
    AppStatusBar.setStatusBar(color: AppColors.primary, iconBrightness: Brightness.light);
  }

  Future<void> _initialize() async {
    userId.value = AppStorage().getUserId() ?? '';

    if (userId.value.isNotEmpty) {
      SocketService().connect(userId.value, '');
    }
    SocketService().messageStream.listen((data) {
      try {
        final incomingMessage = ChatEvent.fromJson(data);
        final String? incomingChatBoxId = incomingMessage.text.chatBoxId;
        final String? currentChatBoxId = chatId.value;

        if (incomingChatBoxId != currentChatBoxId) {
          return;
        }
        isUserBlocked.value = incomingMessage.text.isBlocked ?? false;

        final messageText = incomingMessage.text.message?.trim().isNotEmpty == true
            ? incomingMessage.text.message!.trim()
            : (incomingMessage.text.content?.trim().isNotEmpty == true
                  ? incomingMessage.text.content!.trim()
                  : '');

        if (messageText.isEmpty) {
          AppLogger.instance.w('⚠️ Skipped empty chat message.');
          return;
        }

        final messageId = DateTime.now().millisecondsSinceEpoch.toString();

        final sentMessage = UserChatData(
          sId: messageId,
          sender: incomingMessage.text.sender ?? 'unknown',
          message: incomingMessage.text.message ?? incomingMessage.text.content ?? '',
          timestamp: incomingMessage.timestamp,
        );

        addMessageToList(sentMessage);

        AppLogger.instance.i('💬 New chat: ${sentMessage.message}');
      } catch (e) {
        AppLogger.instance.e('❌ Error parsing socket message: $e');
      }
    });
  }

  Future<void> _getChatHistory() async {
    if (isLoading.value) return;

    isLoading.value = true;
    Get.closeAllSnackbars();

    showLoaderDialog(Get.context!);
    try {
      GetUserChatHistory request = GetUserChatHistory(receiver: receiverId.value);
      var result = await userChatRepo.getAllChatHistory(request);
      isLoading.value = false;
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }
      if (result is ApiSuccess<UserAllChatHistoryResponse>) {
        sampleMessages.addAll(result.data.userChat?.data ?? []);
        sampleMessages.sort((a, b) => a.timestamp!.compareTo(b.timestamp!));
        WidgetsBinding.instance.addPostFrameCallback((_) {
          scrollToBottom(animate: false);
        });
      } else if (result is ApiFailure<UserAllChatHistoryResponse>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackbarUtil.showError('${S.current.error}: $e');
    } finally {
      if (Get.isDialogOpen ?? false) {
        await Future.delayed(Duration(milliseconds: 1500));
        Get.back();
      }
      isLoading.value = false;
    }
  }

  Future<void> sendMessage() async {
    if (isLoading.value) return;
    if (isUserBlocked.value) return;

    final text = messageController.text.trim();
    if (text.isEmpty) return;
    Get.closeAllSnackbars();
    // showLoaderDialog(Get.context!);
    try {
      SendUserMessageRequest requestModel = SendUserMessageRequest(
        receiver: receiverId.value,
        message: messageController.text.trim(),
      );
      var result = await userChatRepo.sendUserMessage(requestModel);

      if (result is ApiSuccess<SendUserResponse>) {
        sendMessageResponse.value = result.data.chat;

        if (sendMessageResponse.value != null) {
          addMessageToList(sendMessageResponse.value!);
        }

        messageController.clear();
        isLoading.value = false;
      } else if (result is ApiFailure<SendUserResponse>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackbarUtil.showError('${S.current.error}: $e');
    } finally {
      if (Get.isDialogOpen ?? false) {
        await Future.delayed(Duration(milliseconds: 1500));
        Get.back();
      }
      isLoading.value = false;
    }
  }

  void addMessageToList(UserChatData message) {
    if (!sampleMessages.any((m) => m.sId == message.sId)) {
      sampleMessages.add(message);
      sampleMessages.sort((a, b) => a.timestamp!.compareTo(b.timestamp!));

      WidgetsBinding.instance.addPostFrameCallback((_) {
        scrollToBottom(animate: true);
      });
    }
  }

  void scrollToBottom({bool animate = true}) {
    if (!scrollController.hasClients) return;

    if (animate) {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    } else {
      scrollController.jumpTo(scrollController.position.maxScrollExtent);
    }
  }

  Future<void> unblockUser() async {
    try {
      BlockUnblockUserRequest request = BlockUnblockUserRequest(blockedUserId: receiverId.value);
      var result = await userChatRepo.unblockUser(request);

      if (result is ApiSuccess<SuccessResponseModel>) {
        isUserBlocked.value = false;
        isBlockerByMe.value = false;

        SnackbarUtil.showSuccess(result.data.message ?? '');
      } else if (result is ApiFailure<SuccessResponseModel>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackbarUtil.showError('${S.current.error}: $e');
    } finally {
      if (Get.isDialogOpen ?? false) {
        await Future.delayed(Duration(milliseconds: 1500));
        Get.back();
      }
      isLoading.value = false;
      // _getChatHistory();
    }
  }

  Future<void> blockUser() async {
    try {
      BlockUnblockUserRequest request = BlockUnblockUserRequest(blockedUserId: receiverId.value);
      var result = await userChatRepo.blockUser(request);

      if (result is ApiSuccess<SuccessResponseModel>) {
        isUserBlocked.value = true;
        isBlockerByMe.value = true;
        SnackbarUtil.showSuccess(result.data.message ?? '');
      } else if (result is ApiFailure<SuccessResponseModel>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackbarUtil.showError('${S.current.error}: $e');
    } finally {
      if (Get.isDialogOpen ?? false) {
        await Future.delayed(Duration(milliseconds: 1500));
        Get.back();
      }
      isLoading.value = false;
      // _getChatHistory();
    }
  }

  Future<void> clearChat() async {
    messageFocusNode.unfocus();
    try {
      GetUserChatHistory request = GetUserChatHistory(receiver: receiverId.value);
      var result = await userChatRepo.deleteChatHistory(request);

      if (result is ApiSuccess<SuccessResponseModel>) {
        sampleMessages.clear();
        SnackbarUtil.showError(result.data.message ?? '');
      } else if (result is ApiFailure<SuccessResponseModel>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackbarUtil.showError('${S.current.error}: $e');
    } finally {
      if (Get.isDialogOpen ?? false) {
        await Future.delayed(Duration(milliseconds: 1500));
        Get.back();
      }
      isLoading.value = false;
      _getChatHistory();
    }
  }

  @override
  void onClose() {
    SocketService().disconnect();
    messageFocusNode.unfocus();
    scrollController.dispose();
    messageController.dispose();
    super.onClose();
  }

  @override
  void dispose() {
    NotificationService().activeChatUserId.value = null;

    messageFocusNode.unfocus();
    scrollController.dispose();
    messageController.dispose();
    SocketService().disconnect();
    super.dispose();
  }
}

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/core/utils/app_logger.dart';
import 'package:nas_iii/core/utils/socket_service.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/data/model/request_model/admin_chat_request/get_chat_request.dart';
import 'package:nas_iii/data/model/request_model/admin_chat_request/send_message_request.dart';
import 'package:nas_iii/data/model/response_model/admin_chat_response/admin_chat_box_response.dart';
import 'package:nas_iii/data/model/response_model/admin_chat_response/admin_message_response.dart';
import 'package:nas_iii/data/model/response_model/admin_chat_response/chat_list_response.dart';
import 'package:nas_iii/data/model/response_model/admin_chat_response/event_model.dart';
import 'package:nas_iii/domain/repositories/admin_chat_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

class AdminChatScreenController extends GetxController {
  final adminRepo = Get.find<AdminChatRepository>();
  final Rx<String> userId = Rx('');
  final Rx<bool> isLoading = Rx(false);
  final Rxn<ChatBoxData> chatBoxData = Rxn();
  final RxList<ChatMessage> sampleMessages = RxList();
  final Rx<String> chatBoxId = Rx('');
  final ScrollController scrollController = ScrollController();
  final Rxn<SendMessageData> sendMessageResponse = Rxn();
  final TextEditingController messageController = TextEditingController();
  final FocusNode messageFocusNode = FocusNode();

  @override
  void onInit() {
    _initialize();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _getChatBox();
    });
    messageFocusNode.addListener(() {
      if (messageFocusNode.hasFocus) {
        scrollToBottom(delay: 50);
      }
    });
    super.onInit();
  }

  Future<void> _initialize() async {
    userId.value = AppStorage().getUserId() ?? '';
    if (userId.value.isNotEmpty) {
      SocketService().connect(userId.value, '');
    }
    SocketService().messageStream.listen((data) {
      try {
        final incomingMessage = ChatEvent.fromJson(data);
        final messageId = DateTime.now().millisecondsSinceEpoch.toString();
        final sentMessage = ChatMessage(
          id: messageId,
          chatBoxId: incomingMessage.text.chatBoxId,
          senderType: incomingMessage.text.senderType,
          content: incomingMessage.text.content,
          createdAt: incomingMessage.timestamp,
        );

        addMessageToList(sentMessage);
      } catch (e) {
        AppLogger.instance.e('Error parsing socket message: $e');
      }
    });
  }

  Future<void> _getChatBox() async {
    if (isLoading.value) return;

    isLoading.value = true;
    Get.closeAllSnackbars();

    showLoaderDialog(Get.context!);
    try {
      var result = await adminRepo.getChatBox();
      isLoading.value = false;
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }
      if (result is ApiSuccess<ChatBoxResponseModel>) {
        chatBoxData.value = result.data.data;
        if (chatBoxData.value != null) {
          chatBoxId.value = chatBoxData.value?.id ?? '';
          _getAllChat(chatBoxData.value?.id ?? '');
        }
      } else if (result is ApiFailure<ChatBoxResponseModel>) {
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

  Future<void> _getAllChat(String chatBoxId) async {
    if (isLoading.value) return;

    isLoading.value = true;

    try {
      GetChatRequest request = GetChatRequest(chatBoxId: chatBoxId);
      var result = await adminRepo.getAllChat(request);

      if (result is ApiSuccess<ChatMessagesResponseModel>) {
        sampleMessages.addAll(result.data.data?.chatMessageList ?? []);
        sampleMessages.sort((a, b) => a.createdAt!.compareTo(b.createdAt!));
        scrollToBottom();
      } else if (result is ApiFailure<ChatMessagesResponseModel>) {
        AppLogger.instance.e(result.error.message);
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

    isLoading.value = true;
    Get.closeAllSnackbars();
    final text = messageController.text.trim();
    if (text.isEmpty) return;
    // showLoaderDialog(Get.context!);
    try {
      SendMessageRequestModel requestModel = SendMessageRequestModel(
        userId: userId.value,
        chatBoxId: chatBoxId.value,
        content: messageController.text,
      );
      var result = await adminRepo.sendAdminMessage(requestModel);

      if (result is ApiSuccess<SendMessageResponseModel>) {
        sendMessageResponse.value = result.data.data;
        final sentMessage = ChatMessage(
          id: result.data.data?.message?.id ?? '',
          chatBoxId: chatBoxId.value,
          senderType: 'user',
          content: result.data.data?.message?.content,
          createdAt: result.data.data?.message?.createdAt,
          isSentByMe: true,
        );

        addMessageToList(sentMessage);
        messageController.clear();
        isLoading.value = false;
      } else if (result is ApiFailure<SendMessageResponseModel>) {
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

  void addMessageToList(ChatMessage message) {
    if (!sampleMessages.any((m) => m.id == message.id)) {
      sampleMessages.add(message);
      sampleMessages.sort((a, b) => a.createdAt!.compareTo(b.createdAt!));
      scrollToBottom();
    }
  }

  void scrollToBottom({int delay = 100}) {
    Future.delayed(Duration(milliseconds: delay), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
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
    messageFocusNode.unfocus();
    scrollController.dispose();
    messageController.dispose();
    SocketService().disconnect();
    super.dispose();
  }
}

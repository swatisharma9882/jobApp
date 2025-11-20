import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/app_logger.dart';
import 'package:nas_iii/core/utils/app_status.dart';
import 'package:nas_iii/core/utils/socket_service.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/data/model/response_model/admin_chat_response/event_model.dart';
import 'package:nas_iii/data/model/response_model/user_chat_response/all_user_history_response.dart';
import 'package:nas_iii/domain/entities/enum/chat_event.dart';
import 'package:nas_iii/domain/repositories/user_chat_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

class UserChatScreenController extends GetxController {
  /// Dependencies
  final userChatRepo = Get.find<UserChatRepository>();

  /// Observables
  final RxBool isLoading = false.obs;
  final RxList<ChatUserData> allUserList = <ChatUserData>[].obs;
  final RxList<ChatUserData> filteredUserList = <ChatUserData>[].obs;

  /// User Info
  final RxString userId = ''.obs;
  final RxString searchQuery = ''.obs;

  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    setStatusBarTheme();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initialize();
    });
    // Listen for search changes
    ever(searchQuery, (_) => _filterUserList());
  }

  void setStatusBarTheme() {
    AppStatusBar.setStatusBar(color: AppColors.primary, iconBrightness: Brightness.dark);
  }

  Future<void> _initialize() async {
    userId.value = AppStorage().getUserId() ?? '';
    if (userId.value.isNotEmpty) {
      SocketService().connect(userId.value, '');
    }
    SocketService().messageStream.listen((data) async {
      try {
        final incomingMessage = ChatEvent.fromJson(data);
        // isUserBlocked.value = incomingMessage.text.isBlocked ?? false;
        final messageText = incomingMessage.text.message?.trim().isNotEmpty == true
            ? incomingMessage.text.message!.trim()
            : (incomingMessage.text.content?.trim().isNotEmpty == true
                  ? incomingMessage.text.content!.trim()
                  : '');

        if (messageText.isEmpty) {
          AppLogger.instance.w('⚠️ Skipped empty chat message.');
          return;
        }
        await fetchAllUsers(isUpdate: true);
      } catch (e) {
        AppLogger.instance.e('❌ Error parsing socket message: $e');
      }
    });
    await fetchAllUsers();
  }

  /// ✅ Fetch all users who have chat history
  Future<void> fetchAllUsers({isUpdate = false}) async {
    if (isLoading.value) return;

    isLoading.value = true;

    if (!isUpdate) {
      Get.closeAllSnackbars();
      Future.microtask(() {
        showLoaderDialog(Get.context!);
      });
    }

    try {
      final result = await userChatRepo.getAllUserList();

      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      if (result is ApiSuccess<UserListHistoryResponse>) {
        allUserList.clear();
        allUserList.addAll(result.data.data ?? []);
        filteredUserList.assignAll(allUserList);
      } else if (result is ApiFailure<UserListHistoryResponse>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      AppLogger.instance.e('❌ Error fetching user list: $e');
      SnackbarUtil.showError('${S.current.error}: $e');
    } finally {
      if (!isUpdate) {
        if (Get.isDialogOpen ?? false) {
          await Future.delayed(Duration(milliseconds: 1500));
          Get.back();
        }
      }

      isLoading.value = false;
    }
  }

  Future<void> openDetailsScreen(ChatUserData user) async {
    Get.toNamed(
      Routes.USER_CHAT_DETAILS_SCREEN,
      arguments: {
        'id': user.id,
        'chat_id': user.chatId,
        'name': user.name,
        'profileImage': user.profileImage,
        'isBlocked': user.isBlocked,
        'isBlockerByMe': user.blockStatus?.isBlockedByMe,
      },
    )?.then((_) {
      fetchAllUsers();
    });
  }

  /// Local search filtering
  void onSearchChanged(String query) {
    searchQuery.value = query.trim().toLowerCase();
  }

  void _filterUserList() {
    if (searchQuery.value.isEmpty) {
      filteredUserList.assignAll(allUserList);
    } else {
      filteredUserList.assignAll(
        allUserList.where((user) {
          final name = user.name?.toLowerCase() ?? '';
          final message = user.lastMessage?.toLowerCase() ?? '';
          return name.contains(searchQuery.value) || message.contains(searchQuery.value);
        }),
      );
    }
  }
}

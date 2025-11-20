import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/app_status.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/data/model/request_model/job_accept_request.dart';
import 'package:nas_iii/data/model/response_model/applied_assistance_list_response.dart';
import 'package:nas_iii/data/model/response_model/selected_assistance_profile_response.dart';
import 'package:nas_iii/domain/repositories/assistance_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

class AssistanceProfileScreenController extends GetxController {
  final Rx<String> userId = Rx('');
  final Rx<String> userTitle = Rx('');
  final Rxn<AcceptedUsers> assistanceUserData = Rxn();
  final assistanceRepo = Get.find<AssistanceRepository>();
  final RxBool isLoading = false.obs;
  final Rx<String> name = 'dd'.obs;

  @override
  void onInit() {
    /// Initialize after build to avoid context issues
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args = Get.arguments;

      if (args is Map) {
        userId.value = args["id"] ?? '';
        userTitle.value = args["title"] ?? '';

        if (userId.value.isNotEmpty) {
          _getAssistanceProfile();
        } else {
          SnackbarUtil.showError('Invalid user id');
        }
      } else {
        SnackbarUtil.showError('Invalid navigation data');
      }
    });


    super.onInit();
  }

  Future<void> _getAssistanceProfile() async {
    if (isLoading.value) return;

    isLoading.value = true;
    Get.closeAllSnackbars();
    showLoaderDialog(Get.context!);

    try {
      JobRequest request = JobRequest(userId: userId.value, userTitle: userTitle.value);
      var result = await assistanceRepo.selectedUserProfile(request);

      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      if (result is ApiSuccess<SelectedAssistanceProfileResponse>) {
        assistanceUserData.value = result.data.data;
      } else if (result is ApiFailure<SelectedAssistanceProfileResponse>) {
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

  Future<void> getDataFromStorage() async {
    name.value = AppStorage().getUserName() ?? '';
  }

  setStatusBarTheme() {
    AppStatusBar.setStatusBar(color: AppColors.primary, iconBrightness: Brightness.light);
  }
}

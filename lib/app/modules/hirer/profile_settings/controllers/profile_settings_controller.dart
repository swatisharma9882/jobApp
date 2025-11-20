import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/app_status.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/data/model/request_model/location_request.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';
import 'package:nas_iii/domain/repositories/login_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/dialogs/genric_dialog.dart';
import 'package:nas_iii/presentation/dialogs/logout_dialog.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

import '../../../../../presentation/dialogs/delete_account_dialog.dart';

class ProfileSettingsController extends GetxController {
  final loginRepo = Get.find<LoginRepository>();
  final Rx<String> name = ''.obs;
  final Rx<String> profilePath = ''.obs;
  final isLoading = false.obs;

  @override
  void onReady() {
    getDataFromStorage();
    super.onReady();
  }

  Future<void> onDeleteAccount() async {
    if (isLoading.value) return;

    isLoading.value = true;

    try {
      LocationRequest request = LocationRequest(lat: 0.0, lng: 0.0);
      Get.closeAllSnackbars();
      showLoaderDialog(Get.context!);
      final result = await loginRepo.deleteAccount(request);

      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      if (result is ApiSuccess<SuccessResponseModel>) {
        SnackbarUtil.showSuccess(result.data.message ?? '');
        await Future.delayed(Duration(milliseconds: 500));
        Get.offAllNamed(Routes.LOGIN_SCREEN);
      } else if (result is ApiFailure<SuccessResponseModel>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackbarUtil.showError('${S.current.error} $e');
    } finally {
      if (Get.isDialogOpen ?? false) {
        await Future.delayed(Duration(milliseconds: 1500));
        Get.back();
      }
      isLoading.value = false;
    }
  }

  Future<void> onLogoutDialog(BuildContext context) async {
    CustomFullScreenDialog.show(context, card: LogoutDialog(), icon: null);
  }

  Future<void> onDeleteDialog(BuildContext context) async {
    CustomFullScreenDialog.show(
      context,
      card: DeleteAccountDialog(onDelete: () => onDeleteAccount()),
      icon: null,
    );
  }

  Future<void> getDataFromStorage() async {
    name.value = AppStorage().getUserName() ?? '';
    profilePath.value = AppStorage().getProfile() ?? '';
  }
  setStatusBarTheme() {
    AppStatusBar.setStatusBar(color: AppColors.primary, iconBrightness: Brightness.light);
  }
}

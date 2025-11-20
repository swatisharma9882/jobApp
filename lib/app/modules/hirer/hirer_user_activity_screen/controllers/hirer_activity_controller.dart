import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/response_model/activity_hirer_response.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';
import 'package:nas_iii/domain/repositories/activity_hirer_user_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

class HirerActivityController extends GetxController {
  final activityRepo = Get.find<ActivityHirerUserRepository>();

  final Rxn<ActivityData> activityData = Rxn();

  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    WidgetsBinding.instance.addPostFrameCallback((v) {
      getActivityData();
    });

    super.onInit();
  }

  Future<void> getActivityData() async {
    if (isLoading.value) return;

    isLoading.value = true;
    Get.closeAllSnackbars();
    showLoaderDialog(Get.context!);

    try {
      var result = await activityRepo.getHirerActivity();

      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      if (result is ApiSuccess<ActivityHireResponse>) {
        activityData.value = result.data.data;
      } else if (result is ApiFailure<ActivityHireResponse>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackbarUtil.showError('${S.current.error}: $e');
    } finally {
      // if (Get.isDialogOpen ?? false) {
      //   await Future.delayed(Duration(milliseconds: 1500));
      //   Get.back();
      // }
      isLoading.value = false;
    }
  }
  Future<void> onDeleteJobs() async {
    if (isLoading.value) return;

    isLoading.value = true;
    Get.closeAllSnackbars();
    showLoaderDialog(Get.context!);

    try {
      var result = await activityRepo.onDeleteHirer();

      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      if (result is ApiSuccess<SuccessResponseModel>) {
        isLoading.value = false;
        getActivityData();
        SnackbarUtil.showSuccess(result.data.message ?? '');
      } else if (result is ApiFailure<SuccessResponseModel>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackbarUtil.showError('${S.current.error}: $e');
    } finally {
      // if (Get.isDialogOpen ?? false) {
      //   await Future.delayed(Duration(milliseconds: 1500));
      //   Get.back();
      // }
      isLoading.value = false;
    }
  }
}

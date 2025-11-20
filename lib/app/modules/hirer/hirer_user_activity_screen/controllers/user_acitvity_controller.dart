import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/hirer_user_activity_screen/views/user_view/review_simple_dialog.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/job_accept_request.dart';
import 'package:nas_iii/data/model/request_model/review_request.dart';
import 'package:nas_iii/data/model/response_model/activity_user_response.dart';
import 'package:nas_iii/data/model/response_model/job_mark_completed_response.dart';
import 'package:nas_iii/data/model/response_model/review_response.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';
import 'package:nas_iii/domain/repositories/activity_hirer_user_repository.dart';
import 'package:nas_iii/domain/repositories/review_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/dialogs/genric_dialog.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

import '../../../../../generated/assets.dart';

class UserActivityController extends GetxController {
  final activityRepo = Get.find<ActivityHirerUserRepository>();
  final ReviewRepository reviewRepo = Get.find<ReviewRepository>();

  final Rxn<UserResponse> userActivityResponse = Rxn();

  final RxBool isLoading = false.obs;
  final RxInt selectedRating = 0.obs;
  final Rxn<JobCompleteData> markCompletedResponse = Rxn();
  final FocusNode reviewFocusNode = FocusNode();

  @override
  void onInit() {
    WidgetsBinding.instance.addPostFrameCallback((v) {
      getActivityData();
    });
    super.onInit();
  }

  void setRating(int rating) {
    selectedRating.value = rating;
  }

  Future<void> openSimpleReviewDialog(BuildContext context) async {
    CustomFullScreenDialog.show(
      context,
      icon: Image.asset(Assets.imagesDoneTick, scale: 4.2),
      card: ReviewSimpleDialog(),
    );
  }

  Future<void> submitReview(String review) async {
    if (isLoading.value) return;

    final ReviewRequest request = ReviewRequest(
      jobId: markCompletedResponse.value?.jobId ?? '',
      userId: markCompletedResponse.value?.selectedAssistant?.id,
      hirerId: markCompletedResponse.value?.hirer?.id,
      rating: selectedRating.value.toDouble(),
      comment: review,
    );

    isLoading.value = true;
    Get.closeAllSnackbars();
    showLoaderDialog(Get.context!);

    try {
      final result = await reviewRepo.addUserReview(request);

      if (Get.isDialogOpen ?? false) Get.back();

      if (result is ApiSuccess<ReviewResponse>) {
        isLoading.value = false;
        getActivityData();
        SnackbarUtil.showSuccess(S.current.reviewSubmittedSuccessfully);
      } else if (result is ApiFailure<ReviewResponse>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      if (Get.isDialogOpen ?? false) Get.back();
      SnackbarUtil.showError('${S.current.error} $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getActivityData() async {
    if (isLoading.value) return;

    isLoading.value = true;
    Get.closeAllSnackbars();
    showLoaderDialog(Get.context!);

    try {
      var result = await activityRepo.getUserActivity();

      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      if (result is ApiSuccess<ActivityUserResponse>) {
        userActivityResponse.value = result.data.data;
      } else if (result is ApiFailure<ActivityUserResponse>) {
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

  Future<void> onMarkDoneJob(String? id, BuildContext context) async {
    if (isLoading.value) return;

    isLoading.value = true;
    Get.closeAllSnackbars();
    showLoaderDialog(Get.context!);

    try {
      JobRequest request = JobRequest(jobId: id);
      var result = await activityRepo.onMarkDone(request);

      if (Get.isDialogOpen ?? false) {
        Get.back();
      }

      if (result is ApiSuccess<MarkJobCompleteResponse>) {
        isLoading.value = false;
        markCompletedResponse.value = result.data.data;
        openSimpleReviewDialog(context);
      } else if (result is ApiFailure<MarkJobCompleteResponse>) {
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
      var result = await activityRepo.onDelete();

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

  Future<void> withdrawJob(String jobId) async {
    if (isLoading.value) return;

    isLoading.value = true;
    Get.closeAllSnackbars();
    showLoaderDialog(Get.context!);

    try {
      JobRequest request = JobRequest(jobId: jobId);
      var result = await activityRepo.onWithdrawJob(request);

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

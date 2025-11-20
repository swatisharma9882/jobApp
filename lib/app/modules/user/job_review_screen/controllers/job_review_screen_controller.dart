import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/app_status.dart';
import 'package:nas_iii/data/model/request_model/job_details_accept_request.dart';
import 'package:nas_iii/data/model/response_model/hirer_response_model.dart';
import 'package:nas_iii/data/model/response_model/job_review_response.dart';
import 'package:nas_iii/domain/repositories/near_by_jobs_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

class JobReviewScreenController extends GetxController {
  Rxn<JobDetailData> jobDetails = Rxn();
  Rxn<UserProfileData> profileResponse = Rxn();
  final nearByJobRepo = Get.find<NearByJobsRepository>();

  // final jobId = Get.arguments;
  final Rx<String> jobId = Rx('');
  final Rx<bool> shouldProfile = Rx(false);
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments as Map<String, dynamic>?;

    final userId = args?['id'] ?? '';
    final shouldFetchApi = args?['shouldFetchApi'] ?? false;

    if (userId.isEmpty || userId == '_') {
      SnackbarUtil.showError("Job ID is missing");

      Future.delayed(const Duration(milliseconds: 500), () {
        if (Get.isOverlaysOpen) Get.back();
        Get.back();
      });
      return;
    }

    if (!userId.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        jobId.value = userId;

        if (shouldFetchApi) {
          _getProfileDetails();
        } else {
          _getJobsDetails();
        }
      });
    }
  }

  Future<void> _getJobsDetails() async {
    if (isLoading.value) return;

    isLoading.value = true;
    Get.closeAllSnackbars();
    showLoaderDialog(Get.context!);
    try {
      JobDetailsAcceptRequest detailsAcceptRequest = JobDetailsAcceptRequest(jobId: jobId.value);

      var result = await nearByJobRepo.getJobsDetails(detailsAcceptRequest);

      if (Get.isDialogOpen ?? false) {
        Get.back();
      }
      if (result is ApiSuccess<JobDetailResponse>) {
        jobDetails.value = result.data.data;
      } else if (result is ApiFailure<JobDetailResponse>) {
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

  Future<void> _getProfileDetails() async {
    if (isLoading.value) return;

    isLoading.value = true;
    Get.closeAllSnackbars();
    showLoaderDialog(Get.context!);
    try {
      JobDetailsAcceptRequest detailsAcceptRequest = JobDetailsAcceptRequest(id: jobId.value);

      var result = await nearByJobRepo.getProfileDetails(detailsAcceptRequest);

      if (Get.isDialogOpen ?? false) {
        Get.back();
      }
      if (result is ApiSuccess<HirerResponseModel>) {
        shouldProfile.value = true;
        profileResponse.value = result.data.data;
      } else if (result is ApiFailure<HirerResponseModel>) {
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

  setStatusBarTheme() async {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppStatusBar.setStatusBar(color: AppColors.primary, iconBrightness: Brightness.dark);
    });
  }
}

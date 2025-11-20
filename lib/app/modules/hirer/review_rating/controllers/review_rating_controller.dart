import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/response_model/reviewed_jobs_response.dart';
import 'package:nas_iii/data/model/response_model/unreviewed_jobs_response.dart';
import 'package:nas_iii/domain/repositories/review_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

class ReviewRatingController extends GetxController {
  /// Observables
  final RxList<UnreviewedJob> reviews = <UnreviewedJob>[].obs;
  final RxBool isLoading = false.obs;
  final RxString jobId = ''.obs;
  final RxInt selectedRating = 0.obs;

  /// Dependencies
  final reviewRepo = Get.find<ReviewRepository>();

  /// Text controllers
  final TextEditingController reviewController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  /// State
  late String userId;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initData();
    });
  }

  Future<void> _initData() async {
    // If jobId is passed via arguments
    if (Get.arguments != null && Get.arguments is String) {
      jobId.value = Get.arguments;
    }

    await loadReviewedJobs();
  }

  /// Fetch reviewed jobs
  Future<void> loadReviewedJobs({bool refresh = false}) async {
    if (isLoading.value && !refresh) return;
    isLoading.value = true;
    Get.closeAllSnackbars();
    showLoaderDialog(Get.context!);
    try {
      final result = await reviewRepo.getReviewedJobsReview();
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }
      if (result is ApiSuccess<ReviewedJobsResponse>) {
        if (result.data.data != null) {
          reviews.assignAll(result.data.data!);
        }
      } else if (result is ApiFailure<ReviewedJobsResponse>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      SnackbarUtil.showError(S.of(Get.context!).errorE);
    } finally {
      if (Get.isDialogOpen ?? false) {
        await Future.delayed(Duration(milliseconds: 1500));
        Get.back();
      }
      isLoading.value = false;
    }
  }

  /// Rating setter
  void setRating(int rating) {
    selectedRating.value = rating;
  }

  /// Cleanup
  @override
  void onClose() {
    reviewController.dispose();
    super.onClose();
  }
}

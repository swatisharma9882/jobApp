import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/review_request.dart';
import 'package:nas_iii/data/model/response_model/unreviewed_jobs_response.dart';
import 'package:nas_iii/data/model/response_model/review_response.dart';
import 'package:nas_iii/domain/repositories/review_repository.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_loader.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

class AddReviewController extends GetxController {
  final ReviewRepository reviewRepo = Get.find<ReviewRepository>();

  final TextEditingController reviewController = TextEditingController();
  final GlobalKey<FormState> reviewForm = GlobalKey<FormState>();
  final reviewTextFocus = FocusNode();

  final RxDouble selectedRating = 0.0.obs;
  final RxBool isLoading = false.obs;
  final RxList<UnreviewedJob> unreviewedJobs = <UnreviewedJob>[].obs;

  final RxString selectedJobId = ''.obs;
  final RxString selectedReviewerId = ''.obs;
  final RxBool isHirerReview = false.obs;
  final RxInt selectedJobIndex = 0.obs;
  final Rx<String> passedJobId = Rx('');
  late PageController pageController;

  final Rxn<double> keyboardHeight = Rxn();

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(viewportFraction: 0.82);
    final args = Get.arguments;
    if (args is Map<String, dynamic> && args['jobId'] != null) {
      passedJobId.value = args['jobId'].toString();
    } else {
      passedJobId.value = '';
    }
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await fetchUnreviewedJobs();

      if (passedJobId.value.isNotEmpty) {
        Future.delayed(const Duration(milliseconds: 200), () {
          moveToJobById(passedJobId.value);
        });
      }
    });
  }

  Future<void> fetchUnreviewedJobs({bool refresh = false}) async {
    if (isLoading.value && !refresh) return;

    isLoading.value = true;
    Get.closeAllSnackbars();
    showLoaderDialog(Get.context!);

    try {
      final result = await reviewRepo.getUnreviewedJobsReview();

      if (Get.isDialogOpen ?? false) Get.back();

      if (result is ApiSuccess<UnreviewedJobsResponse>) {
        final response = result.data;

        if (response.data.isNotEmpty) {
          unreviewedJobs.assignAll(response.data);
          updateSelectedJob(0);
        } else {
          unreviewedJobs.clear();
        }
      } else if (result is ApiFailure<UnreviewedJobsResponse>) {
        SnackbarUtil.showError(result.error.message);
      }
    } catch (e) {
      if (Get.isDialogOpen ?? false) Get.back();
      SnackbarUtil.showError(S.current.errorE);
    } finally {
      isLoading.value = false;
    }
  }

  /// 🔹 Helper to set selected job based on index
  void updateSelectedJob(int index) {
    final job = unreviewedJobs[index];
    selectedJobIndex.value = index;
    selectedJobId.value = job.id;
    isHirerReview.value = job.isHirer;

    if (job.isHirer) {
      // Hirer reviewing assistant
      selectedReviewerId.value = job.selectedAssistant?.id ?? job.selectedAssistantId ?? '';
    } else {
      // Assistant reviewing hirer
      selectedReviewerId.value = job.hirer?.id ?? job.hirerId ?? '';
    }
  }

  void moveToJobById(String jobId) {
    if (unreviewedJobs.isEmpty) {
      print('⚠️ Unreviewed jobs list is empty when trying to move to job.');
      return;
    }

    final index = unreviewedJobs.indexWhere((job) => job.id == jobId);
    if (index != -1) {
      selectedJobIndex.value = index;
      updateSelectedJob(index);
      pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      SnackbarUtil.showError(S.current.selectedJobNotFoundInUnreviewedList);
    }
  }

  void setRating(double rating) {
    selectedRating.value = rating;
  }

  Future<void> submitReview() async {
    if (isLoading.value) return;
    if (!reviewForm.currentState!.validate()) return;

    final ReviewRequest request = ReviewRequest(
      jobId: selectedJobId.value,
      userId: isHirerReview.value ? selectedReviewerId.value : null,
      hirerId: isHirerReview.value ? null : selectedReviewerId.value,
      rating: selectedRating.value,
      comment: reviewController.text.trim().isNotEmpty ? reviewController.text.trim() : null,
    );

    isLoading.value = true;
    Get.closeAllSnackbars();
    showLoaderDialog(Get.context!);

    try {
      final result = isHirerReview.value
          ? await reviewRepo.addHirerReview(request)
          : await reviewRepo.addUserReview(request);

      if (Get.isDialogOpen ?? false) Get.back();

      if (result is ApiSuccess<ReviewResponse>) {
        reviewTextFocus.unfocus();
        SnackbarUtil.showSuccess(S.current.reviewSubmittedSuccessfully);

        if (selectedJobIndex.value < unreviewedJobs.length) {
          unreviewedJobs.removeAt(selectedJobIndex.value);
        }

        selectedRating.value = 0;
        reviewController.clear();

        if (unreviewedJobs.isNotEmpty) {
          final newIndex = selectedJobIndex.value.clamp(0, unreviewedJobs.length - 1);
          updateSelectedJob(newIndex);

          await pageController.animateToPage(
            newIndex,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        } else {
          SnackbarUtil.showSuccess(S.current.noreviewsavailable);
        }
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

  @override
  void onClose() {
    pageController.dispose();
    reviewController.dispose();
    super.onClose();
  }
}

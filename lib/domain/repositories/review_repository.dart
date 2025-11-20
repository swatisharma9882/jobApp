import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/review_request.dart';
import 'package:nas_iii/data/model/response_model/review_response.dart';
import 'package:nas_iii/data/model/response_model/reviewed_jobs_response.dart';
import 'package:nas_iii/data/model/response_model/unreviewed_jobs_response.dart';

abstract class ReviewRepository {
  Future<ApiResult<ReviewResponse>> addUserReview(ReviewRequest request);

  Future<ApiResult<ReviewResponse>> addHirerReview(ReviewRequest request);

  Future<ApiResult<ReviewedJobsResponse>> getReviewedJobsReview();

  Future<ApiResult<UnreviewedJobsResponse>> getUnreviewedJobsReview();
}

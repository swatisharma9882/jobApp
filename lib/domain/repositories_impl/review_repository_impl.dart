import 'package:nas_iii/core/api/api_client.dart';
import 'package:nas_iii/core/api/api_constants.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/review_request.dart';
import 'package:nas_iii/data/model/response_model/review_response.dart';
import 'package:nas_iii/data/model/response_model/reviewed_jobs_response.dart';
import 'package:nas_iii/data/model/response_model/unreviewed_jobs_response.dart';
import 'package:nas_iii/domain/repositories/review_repository.dart';

class ReviewRepositoryImpl implements ReviewRepository {
  final ApiClient client;

  ReviewRepositoryImpl({required this.client});

  @override
  Future<ApiResult<ReviewResponse>> addUserReview(ReviewRequest request) async {
    final result = await client.post<ReviewResponse>(
      ApiConstants.addUserReview,
      data: request.toJson(),
      fromJson: (json) => ReviewResponse.fromJson(json),
    );

    return result;
  }

  @override
  Future<ApiResult<ReviewResponse>> addHirerReview(ReviewRequest request) async {
    final result = await client.post<ReviewResponse>(
      ApiConstants.addHirerReview,
      data: request.toJson(),
      fromJson: (json) => ReviewResponse.fromJson(json),
    );

    return result;
  }

  @override
  Future<ApiResult<ReviewedJobsResponse>> getReviewedJobsReview() async {
    final result = await client.get<ReviewedJobsResponse>(
      ApiConstants.getReviewedJobs,

      fromJson: (json) => ReviewedJobsResponse.fromJson(json),
    );

    return result;
  }

  @override
  Future<ApiResult<UnreviewedJobsResponse>> getUnreviewedJobsReview() async {
    final result = await client.get<UnreviewedJobsResponse>(
      ApiConstants.getUnreviewedJobs,
      fromJson: (json) => UnreviewedJobsResponse.fromJson(json),
    );

    return result;
  }
}

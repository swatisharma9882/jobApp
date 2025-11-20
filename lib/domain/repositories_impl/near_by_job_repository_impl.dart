import 'package:nas_iii/core/api/api_client.dart';
import 'package:nas_iii/core/api/api_constants.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/job_accept_request.dart';
import 'package:nas_iii/data/model/request_model/job_details_accept_request.dart';
import 'package:nas_iii/data/model/request_model/near_by_job_request.dart';
import 'package:nas_iii/data/model/response_model/accept_job_response.dart';
import 'package:nas_iii/data/model/response_model/hirer_response_model.dart';
import 'package:nas_iii/data/model/response_model/job_review_response.dart';
import 'package:nas_iii/data/model/response_model/near_by_job_response.dart';
import 'package:nas_iii/domain/repositories/near_by_jobs_repository.dart';

class NearByJobRepositoryImpl implements NearByJobsRepository {
  final ApiClient client;

  NearByJobRepositoryImpl({required this.client});

  @override
  Future<ApiResult<NearByJobResponse>> getJobs(JobFilterRequest request) async {
    final result = await client.get<NearByJobResponse>(
      ApiConstants.getAllJob,
      queryParameters: request.toJson(),
      fromJson: (json) => NearByJobResponse.fromJson(json),
    );

    return result;
  }

  @override
  Future<ApiResult<JobDetailResponse>> getJobsDetails(JobDetailsAcceptRequest request) async {
    final result = await client.get<JobDetailResponse>(
      ApiConstants.getJobDetails,
      queryParameters: request.toJson(),
      fromJson: (json) => JobDetailResponse.fromJson(json),
    );

    return result;
  }

  @override
  Future<ApiResult<HirerResponseModel>> getProfileDetails(JobDetailsAcceptRequest request) async {
    final result = await client.get<HirerResponseModel>(
      ApiConstants.getProfileDetails,
      queryParameters: request.toJson(),
      fromJson: (json) => HirerResponseModel.fromJson(json),
    );

    return result;
  }

  @override
  Future<ApiResult<AcceptJobResponse>> acceptJob(JobRequest request) async {
    final result = await client.post<AcceptJobResponse>(
      ApiConstants.acceptJob,
      data: request.toJson(),
      fromJson: (json) => AcceptJobResponse.fromJson(json),
    );

    return result;
  }
}

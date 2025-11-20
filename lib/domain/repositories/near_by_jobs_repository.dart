import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/job_accept_request.dart';
import 'package:nas_iii/data/model/request_model/job_details_accept_request.dart';
import 'package:nas_iii/data/model/request_model/near_by_job_request.dart';
import 'package:nas_iii/data/model/response_model/accept_job_response.dart';
import 'package:nas_iii/data/model/response_model/hirer_response_model.dart';
import 'package:nas_iii/data/model/response_model/job_review_response.dart';
import 'package:nas_iii/data/model/response_model/near_by_job_response.dart';

abstract class NearByJobsRepository {
  Future<ApiResult<NearByJobResponse>> getJobs(JobFilterRequest request);
  Future<ApiResult<JobDetailResponse>> getJobsDetails(JobDetailsAcceptRequest request);
  Future<ApiResult<HirerResponseModel>> getProfileDetails(JobDetailsAcceptRequest request);
  Future<ApiResult<AcceptJobResponse>> acceptJob(JobRequest request);
}

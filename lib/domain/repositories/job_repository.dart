import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/job_request.dart';
import 'package:nas_iii/data/model/response_model/job_response.dart';

abstract class JobRepository {
  Future<ApiResult<JobResponseModel>> createJob(JobRequestModel request);
}

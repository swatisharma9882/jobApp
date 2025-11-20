import 'package:nas_iii/core/api/api_client.dart';
import 'package:nas_iii/core/api/api_constants.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/job_request.dart';
import 'package:nas_iii/data/model/response_model/job_response.dart';
import 'package:nas_iii/domain/repositories/job_repository.dart';

class JobRepositoryImpl implements JobRepository {
  final ApiClient client;

  JobRepositoryImpl({required this.client});

  @override
  Future<ApiResult<JobResponseModel>> createJob(JobRequestModel request) async {
    final result = await client.uploadFiles<JobResponseModel>(
      ApiConstants.createJob,
      files: request.getUploadFiles(),
      additionalData: request.toJson(),
      fromJson: (json) => JobResponseModel.fromJson(json),
    );

    return result;
  }
}

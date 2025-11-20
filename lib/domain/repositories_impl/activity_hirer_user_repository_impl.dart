import 'package:nas_iii/core/api/api_client.dart';
import 'package:nas_iii/core/api/api_constants.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/job_accept_request.dart';
import 'package:nas_iii/data/model/response_model/activity_hirer_response.dart';
import 'package:nas_iii/data/model/response_model/activity_user_response.dart';
import 'package:nas_iii/data/model/response_model/job_mark_completed_response.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';
import 'package:nas_iii/domain/repositories/activity_hirer_user_repository.dart';

class ActivityHirerUserRepositoryImpl implements ActivityHirerUserRepository {
  final ApiClient client;

  ActivityHirerUserRepositoryImpl({required this.client});

  @override
  Future<ApiResult<ActivityHireResponse>> getHirerActivity() async {
    final result = await client.get<ActivityHireResponse>(
      ApiConstants.getHirerActivity,
      fromJson: (json) => ActivityHireResponse.fromJson(json),
    );
    return result;
  }

  @override
  Future<ApiResult<ActivityUserResponse>> getUserActivity() async {
    final result = await client.get<ActivityUserResponse>(
      ApiConstants.getUserActivity,
      fromJson: (json) => ActivityUserResponse.fromJson(json),
    );
    return result;
  }

  @override
  Future<ApiResult<MarkJobCompleteResponse>> onMarkDone(JobRequest request) async {
    final result = await client.post<MarkJobCompleteResponse>(
      ApiConstants.markDoneJob,
      data: request.toJson(),
      fromJson: (json) => MarkJobCompleteResponse.fromJson(json),
    );
    return result;
  }

  @override
  Future<ApiResult<SuccessResponseModel>> onDelete() async {
    final result = await client.post<SuccessResponseModel>(
      ApiConstants.deleteJob,
      fromJson: (json) => SuccessResponseModel.fromJson(json),
    );
    return result;
  }

  @override
  Future<ApiResult<SuccessResponseModel>> onDeleteHirer() async {
    final result = await client.post<SuccessResponseModel>(
      ApiConstants.deleteHirerJob,
      fromJson: (json) => SuccessResponseModel.fromJson(json),
    );
    return result;
  }

  @override
  Future<ApiResult<SuccessResponseModel>> onWithdrawJob(JobRequest request) async {
    final result = await client.post<SuccessResponseModel>(
      ApiConstants.withdrawJob,
      data: request.toJson(),
      fromJson: (json) => SuccessResponseModel.fromJson(json),
    );
    return result;
  }
}

import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/job_accept_request.dart';
import 'package:nas_iii/data/model/response_model/activity_hirer_response.dart';
import 'package:nas_iii/data/model/response_model/activity_user_response.dart';
import 'package:nas_iii/data/model/response_model/job_mark_completed_response.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';

abstract class ActivityHirerUserRepository {
  Future<ApiResult<ActivityHireResponse>> getHirerActivity();

  Future<ApiResult<ActivityUserResponse>> getUserActivity();

  Future<ApiResult<MarkJobCompleteResponse>> onMarkDone(JobRequest request);
  Future<ApiResult<SuccessResponseModel>> onDelete();
  Future<ApiResult<SuccessResponseModel>> onDeleteHirer();
  Future<ApiResult<SuccessResponseModel>> onWithdrawJob(JobRequest request);
}

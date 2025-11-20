import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/job_accept_request.dart';
import 'package:nas_iii/data/model/response_model/accepted_assistance_response.dart';
import 'package:nas_iii/data/model/response_model/applied_assistance_list_response.dart';
import 'package:nas_iii/data/model/response_model/dropdown_list_response.dart';
import 'package:nas_iii/data/model/response_model/selected_assistance_profile_response.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';

abstract class AssistanceRepository {
  Future<ApiResult<DropdownListResponse>> getDropDown();

  Future<ApiResult<AppliedAssistanceListResponse>> getAppliedAssistanceList(JobRequest request);

  Future<ApiResult<AcceptedAssistanceResponse>> acceptAssistanceRequest(JobRequest request);

  Future<ApiResult<SelectedAssistanceProfileResponse>> selectedUserProfile(JobRequest request);
  Future<ApiResult<SuccessResponseModel>> onDeleteJob(JobRequest request);
}

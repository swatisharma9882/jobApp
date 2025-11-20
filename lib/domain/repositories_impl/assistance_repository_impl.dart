import 'package:nas_iii/core/api/api_client.dart';
import 'package:nas_iii/core/api/api_constants.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/job_accept_request.dart';
import 'package:nas_iii/data/model/response_model/accepted_assistance_response.dart';
import 'package:nas_iii/data/model/response_model/applied_assistance_list_response.dart';
import 'package:nas_iii/data/model/response_model/dropdown_list_response.dart';
import 'package:nas_iii/data/model/response_model/selected_assistance_profile_response.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';
import 'package:nas_iii/domain/repositories/assistance_repository.dart';

class AssistanceRepositoryImpl extends AssistanceRepository {
  final ApiClient client;

  AssistanceRepositoryImpl({required this.client});

  @override
  Future<ApiResult<AcceptedAssistanceResponse>> acceptAssistanceRequest(JobRequest request) async {
    final result = await client.post<AcceptedAssistanceResponse>(
      ApiConstants.selectAssistance,
      data: request.toJson(),
      fromJson: (json) => AcceptedAssistanceResponse.fromJson(json),
    );
    return result;
  }

  @override
  Future<ApiResult<AppliedAssistanceListResponse>> getAppliedAssistanceList(
    JobRequest request,
  ) async {
    final result = await client.get<AppliedAssistanceListResponse>(
      ApiConstants.getAppliedAssistanceList,
      queryParameters: request.toJson(),
      fromJson: (json) => AppliedAssistanceListResponse.fromJson(json),
    );
    return result;
  }

  @override
  Future<ApiResult<DropdownListResponse>> getDropDown() async {
    final result = await client.get<DropdownListResponse>(
      ApiConstants.getDropDown,
      fromJson: (json) => DropdownListResponse.fromJson(json),
    );
    return result;
  }

  @override
  Future<ApiResult<SelectedAssistanceProfileResponse>> selectedUserProfile(
    JobRequest request,
  ) async {
    final result = await client.get<SelectedAssistanceProfileResponse>(
      ApiConstants.selectedUserProfile,
      queryParameters: request.toJson(),
      fromJson: (json) => SelectedAssistanceProfileResponse.fromJson(json),
    );
    return result;
  }

  @override
  Future<ApiResult<SuccessResponseModel>> onDeleteJob(JobRequest request) async{
    final result = await client.post<SuccessResponseModel>(
      ApiConstants.deleteNewJob,
      data: request.toJson(),
      fromJson: (json) => SuccessResponseModel.fromJson(json),
    );
    return result;
  }
}

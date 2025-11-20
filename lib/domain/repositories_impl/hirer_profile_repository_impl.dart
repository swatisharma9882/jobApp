import 'package:nas_iii/core/api/api_client.dart';
import 'package:nas_iii/core/api/api_constants.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/profile_request.dart';
import 'package:nas_iii/data/model/response_model/profile_response_model.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';
import 'package:nas_iii/domain/repositories/hirer_profile_repository.dart';

class HirerProfileRepositoryImpl implements HirerProfileRepository {
  final ApiClient client;

  HirerProfileRepositoryImpl({required this.client});

  @override
  Future<ApiResult<ProfileResponseModel>> getProfile() async {
    final result = await client.post<ProfileResponseModel>(
      ApiConstants.profileInformation,
      data: null,
      fromJson: (json) => ProfileResponseModel.fromJson(json),
    );

    return result;
  }

  @override
  Future<ApiResult<SuccessResponseModel>> updateProfile(UpdateProfileRequest request) async {
    final result = await client.uploadFiles<SuccessResponseModel>(
      ApiConstants.updateProfile,
      files: request.getUploadFiles(),
      additionalData: request.toJson(),
      fromJson: (json) => SuccessResponseModel.fromJson(json),
    );

    return result;
  }
}

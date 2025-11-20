import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/model/request_model/profile_request.dart';
import 'package:nas_iii/data/model/response_model/profile_response_model.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';

abstract class HirerProfileRepository {
  Future<ApiResult<ProfileResponseModel>> getProfile();

  Future<ApiResult<SuccessResponseModel>> updateProfile(UpdateProfileRequest request);
}

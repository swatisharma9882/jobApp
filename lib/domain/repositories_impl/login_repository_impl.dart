import 'package:nas_iii/core/api/api_client.dart';
import 'package:nas_iii/core/api/api_constants.dart';
import 'package:nas_iii/core/api/result.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/data/model/request_model/location_request.dart';
import 'package:nas_iii/data/model/request_model/login_request.dart';
import 'package:nas_iii/data/model/request_model/signup_request.dart';
import 'package:nas_iii/data/model/request_model/user_information_request.dart';
import 'package:nas_iii/data/model/response_model/forget_password.dart';
import 'package:nas_iii/data/model/response_model/login_response.dart';
import 'package:nas_iii/data/model/response_model/otp_verification.dart';
import 'package:nas_iii/data/model/response_model/signup_response.dart';
import 'package:nas_iii/data/model/response_model/success_response_model.dart';
import 'package:nas_iii/data/model/response_model/user_information_response.dart';
import 'package:nas_iii/data/model/response_model/verification_response.dart';
import 'package:nas_iii/domain/repositories/login_repository.dart';

class LoginRepositoryImpl implements LoginRepository {
  final ApiClient client;

  LoginRepositoryImpl({required this.client});

  @override
  Future<ApiResult<LoginResponse>> login(LoginRequest request) async {
    final result = await client.post<LoginResponse>(
      ApiConstants.login,
      data: request.toJson(),
      fromJson: (json) => LoginResponse.fromJson(json),
    );

    if (result is ApiSuccess<LoginResponse>) {
      await AppStorage().saveToken(result.data.data?.accessToken ?? '');
    }

    return result;
  }

  @override
  Future<ApiResult<SignupResponse>> signup(SignupRequest request) async {
    final result = await client.uploadFiles<SignupResponse>(
      ApiConstants.signUp,
      files: request.getUploadFiles(),
      additionalData: request.toJson(),
      fromJson: (json) => SignupResponse.fromJson(json),
    );
    if (result is ApiSuccess<SignupResponse>) {
      await AppStorage().saveToken(result.data.data?.accessToken ?? '');
    }
    return result;
  }

  @override
  Future<ApiResult<UserInformationResponse>> profileUpdate(UserInformationRequest request) async {
    final result = await client.uploadFiles<UserInformationResponse>(
      ApiConstants.updateProfile,
      files: request.getUploadFiles(),
      additionalData: request.toJson(),
      fromJson: (json) => UserInformationResponse.fromJson(json),
    );

    return result;
  }

  @override
  Future<ApiResult<OtpVerifyResponse>> verifyCode(Map<String, dynamic> request) async {
    final result = await client.post<OtpVerifyResponse>(
      ApiConstants.verifyOtp,
      data: request,
      fromJson: (json) => OtpVerifyResponse.fromJson(json),
    );
    if (result is ApiSuccess<OtpVerifyResponse>) {
      await AppStorage().saveToken(result.data.data?.token ?? '');
    }

    return result;
  }

  @override
  Future<ApiResult<VerificationResponse>> setPassword(Map<String, dynamic> request) async {
    final result = await client.post<VerificationResponse>(
      ApiConstants.setPassword,
      data: request,
      fromJson: (json) => VerificationResponse.fromJson(json),
    );

    return result;
  }

  @override
  Future<ApiResult<ForgetPasswordResponse>> forgetPassword(Map<String, dynamic> request) async {
    final result = await client.post<ForgetPasswordResponse>(
      ApiConstants.forgetPassword,
      data: request,
      fromJson: (json) => ForgetPasswordResponse.fromJson(json),
    );

    return result;
  }

  @override
  Future<ApiResult<OtpVerifyResponse>> verifyCodeForgetPassword(
    Map<String, dynamic> request,
  ) async {
    final result = await client.post<OtpVerifyResponse>(
      ApiConstants.verifyOtpForgetPassword,
      data: request,
      fromJson: (json) => OtpVerifyResponse.fromJson(json),
    );
    if (result is ApiSuccess<OtpVerifyResponse>) {
      await AppStorage().saveToken(result.data.data?.token ?? '');
    }

    return result;
  }

  @override
  Future<ApiResult<OtpVerifyResponse>> resendOtp(Map<String, dynamic> request) async {
    final result = await client.post<OtpVerifyResponse>(
      ApiConstants.resendOtp,
      data: request,
      fromJson: (json) => OtpVerifyResponse.fromJson(json),
    );
    if (result is ApiSuccess<OtpVerifyResponse>) {
      await AppStorage().saveToken(result.data.data?.token ?? '');
    }

    return result;
  }

  @override
  Future<ApiResult<SuccessResponseModel>> deleteAccount(LocationRequest request) async {
    final result = await client.post<SuccessResponseModel>(
      ApiConstants.deleteAccount,
      data: request,
      fromJson: (json) => SuccessResponseModel.fromJson(json),
    );

    return result;
  }

  @override
  Future<ApiResult<SuccessResponseModel>> updateLocation(LocationRequest request) async {
    final result = await client.post<SuccessResponseModel>(
      ApiConstants.updateLocation,
      data: request,
      fromJson: (json) => SuccessResponseModel.fromJson(json),
    );

    return result;
  }
}

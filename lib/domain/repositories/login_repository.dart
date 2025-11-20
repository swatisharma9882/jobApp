import 'package:nas_iii/core/api/result.dart';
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

abstract class LoginRepository {
  Future<ApiResult<LoginResponse>> login(LoginRequest request);

  Future<ApiResult<SignupResponse>> signup(SignupRequest request);

  Future<ApiResult<UserInformationResponse>> profileUpdate(UserInformationRequest request);

  Future<ApiResult<OtpVerifyResponse>> verifyCode(Map<String, dynamic> request);

  Future<ApiResult<OtpVerifyResponse>> verifyCodeForgetPassword(Map<String, dynamic> request);

  Future<ApiResult<OtpVerifyResponse>> resendOtp(Map<String, dynamic> request);

  Future<ApiResult<VerificationResponse>> setPassword(Map<String, dynamic> request);

  Future<ApiResult<ForgetPasswordResponse>> forgetPassword(Map<String, dynamic> request);

  Future<ApiResult<SuccessResponseModel>> deleteAccount(LocationRequest request);
  Future<ApiResult<SuccessResponseModel>> updateLocation(LocationRequest request);
}

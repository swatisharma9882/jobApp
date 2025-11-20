import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' as get_data;
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/api/api_constants.dart';
import 'package:nas_iii/core/utils/app_logger.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'exceptions.dart';
import 'result.dart';

class ApiClient {
  final Dio _dio;

  ApiClient({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: ApiConstants.baseUrl,
              connectTimeout: const Duration(seconds: 30),
              receiveTimeout: const Duration(seconds: 30),
              headers: ApiConstants.defaultHeaders,
            ),
          ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = AppStorage().getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          if (e.response?.statusCode == 401) {
            _handleUnauthorized();
          }
          return handler.next(e);
        },
      ),
    );
    _dio.interceptors.add(
      LogInterceptor(
        logPrint: (obj) => debugPrint(obj.toString()),
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
        error: true,
      ),
    );
  }

  void _handleUnauthorized() {
    AppLogger.instance.e("Unauthorized (401) detected, redirecting to login...");
    Future.delayed(const Duration(milliseconds: 300), () async {
      await AppStorage().clearAll();

      if (get_data.Get.currentRoute != Routes.LOGIN_SCREEN) {
        get_data.Get.offAllNamed(Routes.LOGIN_SCREEN);
      }
    });
  }

  Future<ApiResult<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic json) fromJson,
    Options? options,
  }) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParameters, options: options);
      return _processResponse<T>(response, fromJson);
    } on DioException catch (dioErr) {
      AppLogger.instance.e("--->${dioErr.response?.data.toString()}");
      return ApiFailure<T>(_handleDioError(dioErr));
    } catch (e) {
      AppLogger.instance.e("---> ${e.toString()}");
      return ApiFailure<T>(ApiException(message: e.toString()));
    }
  }

  Future<ApiResult<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic json) fromJson,
    Options? options,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return _processResponse<T>(response, fromJson);
    } on DioException catch (dioErr) {
      AppLogger.instance.e("--->${dioErr.response?.data.toString()}");

      return ApiFailure<T>(_handleDioError(dioErr));
    } catch (e) {
      AppLogger.instance.e("---> ${e.toString()}");

      return ApiFailure<T>(ApiException(message: e.toString()));
    }
  }

  ApiResult<T> _processResponse<T>(Response response, T Function(dynamic json) fromJson) {
    final statusCode = response.statusCode;
    final responseData = response.data;

    if (statusCode == null) {
      return ApiFailure<T>(ApiException(message: 'No status code'));
    }

    if (statusCode >= 200 && statusCode < 300) {
      try {
        final T data = fromJson(responseData);
        return ApiSuccess<T>(data);
      } catch (e) {
        AppLogger.instance.e('Data parsing error: ${e.toString()}');
        return ApiFailure<T>(
          ApiException(message: 'Data parsing error: ${e.toString()}', statusCode: statusCode),
        );
      }
    } else if (statusCode == 400) {
      return ApiFailure<T>(
        BadRequestException(message: responseData.toString(), statusCode: statusCode),
      );
    } else if (statusCode == 401) {
      return ApiFailure<T>(
        UnauthorizedException(message: responseData.toString(), statusCode: statusCode),
      );
    } else if (statusCode == 404) {
      return ApiFailure<T>(
        NotFoundException(message: responseData.toString(), statusCode: statusCode),
      );
    } else if (statusCode >= 500) {
      return ApiFailure<T>(InternalServerErrorException(statusCode: statusCode));
    } else {
      return ApiFailure<T>(ApiException(message: 'Unknown error', statusCode: statusCode));
    }
  }

  Future<ApiResult<T>> uploadFiles<T>(
    String path, {
    required Map<String, File?>? files,
    Map<String, dynamic>? additionalData,
    required T Function(dynamic json) fromJson,
    Options? options,
  }) async {
    try {
      final formMap = <String, dynamic>{};

      if (files != null) {
        for (final entry in files.entries) {
          final file = entry.value;
          if (file != null) {
            formMap[entry.key] = await MultipartFile.fromFile(
              file.path,
              filename: file.path.split('/').last,
            );
          }
        }
      }

      if (additionalData != null) {
        formMap.addAll(additionalData);
      }

      final formData = FormData.fromMap(formMap);
      AppLogger.instance.i("${formData.files} ${additionalData.toString()}");
      final response = await _dio.post(path, data: formData, options: options);
      return _processResponse<T>(response, fromJson);
    } on DioException catch (dioErr) {
      return ApiFailure<T>(_handleDioError(dioErr));
    } catch (e) {
      return ApiFailure<T>(ApiException(message: e.toString()));
    }
  }

  ApiException _handleDioError(DioException dioErr) {
    if (dioErr.type == DioExceptionType.connectionTimeout ||
        dioErr.type == DioExceptionType.sendTimeout ||
        dioErr.type == DioExceptionType.receiveTimeout) {
      return TimeoutException();
    } else if (dioErr.type == DioExceptionType.badResponse) {
      final statusCode = dioErr.response?.statusCode;
      final data = dioErr.response?.data;
      switch (statusCode) {
        case 400:
          return BadRequestException(message: data["message"], statusCode: statusCode);
        case 401:
          return UnauthorizedException(message: data["message"], statusCode: statusCode);
        case 404:
          return NotFoundException(
            message: data["message"] ?? "Something went wrong",
            statusCode: statusCode,
          );
        case 500:
          return InternalServerErrorException(statusCode: statusCode);
        default:
          return ApiException(message: data["message"] ?? 'Bad response', statusCode: statusCode);
      }
    } else if (dioErr.type == DioExceptionType.badCertificate) {
      return ApiException(message: 'Bad Certificate');
    } else if (dioErr.type == DioExceptionType.unknown) {
      return ApiException(message: dioErr.message ?? 'Unknown network error');
    } else {
      return ApiException(message: dioErr.message ?? '');
    }
  }
}

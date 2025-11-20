
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException({required this.message, this.statusCode});

  @override
  String toString() => 'ApiException(code: $statusCode, message: $message)';
}

class NetworkException extends ApiException {
  NetworkException({super.message = 'No Internet connection'});
}

class TimeoutException extends ApiException {
  TimeoutException({super.message = 'Request timeout'});
}

class BadRequestException extends ApiException {
  BadRequestException({super.message = 'Bad request', super.statusCode});

}

class UnauthorizedException extends ApiException {

  UnauthorizedException({super.message = 'Unauthorized', super.statusCode});
}

class NotFoundException extends ApiException {
  NotFoundException({super.message = 'Not found', super.statusCode});
}

class InternalServerErrorException extends ApiException {
  InternalServerErrorException({super.message = 'Internal server error', super.statusCode});
}

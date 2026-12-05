import 'package:dio/dio.dart';
import 'package:kickoff/core/exception/app_exception.dart';

class DioExceptionMapper {

  static AppException map(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout: return const TimeoutException();
      case DioExceptionType.connectionError: return const NetworkException();
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        switch (statusCode) {
          case 401: return const UnauthorizedException();
          case 403: return const ForbiddenException();
          case 404: return const NotFoundException();
          case 429: return const RateLimitException();
          case 500:
          case 502:
          case 503:
          case 504: return ServerException('$statusCode - server error', statusCode);
          default: return UnknownException(error.response?.statusMessage ?? 'Unknown response from server.');
        }

      default: return UnknownException(error.message ?? 'Unexpected network error.');
    }
  }
}
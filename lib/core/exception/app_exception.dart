class AppException implements Exception {
  final String message;
  final String? code;
  final int? statusCode;

  const AppException(this.message, {this.code, this.statusCode});

  @override
  String toString() => message;
}

class NetworkException extends AppException { const NetworkException([super.message = 'Check your connection.']); }
class TimeoutException extends AppException { const TimeoutException([super.message = 'Timeout error.']); }

class UnauthorizedException extends AppException {
  const UnauthorizedException([super.message = 'Unauthorized request. Please check your API Key.']) : super(statusCode: 401);
}

class ForbiddenException extends AppException {
  const ForbiddenException([super.message = 'Forbidden, check your user status.']) : super(statusCode: 403);
}

class NotFoundException extends AppException { const NotFoundException([super.message = 'Not found.']) : super(statusCode: 404); }

class RateLimitException extends AppException {
  const RateLimitException([super.message = 'You are being rate limited.']) : super(statusCode: 429);
}

class ServerException extends AppException {
  const ServerException([super.message = 'Server error.', int? statusCode]) : super(statusCode: statusCode ?? 500);
}

class UnknownException extends AppException { const UnknownException([super.message = 'Unknown error.']); }
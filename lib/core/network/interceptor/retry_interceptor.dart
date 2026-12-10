import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:kickoff/app/common/constant/app_config.dart';

class RetryInterceptor extends Interceptor {
  final Dio dio;
  final int maxRetries;
  final Duration retryInterval;

  RetryInterceptor({required this.dio, this.maxRetries = 2, this.retryInterval = const Duration(seconds: 2)});

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final requestOptions = err.requestOptions;
    int retryCount = requestOptions.extra['retryCount'] ?? 0;
    bool usedSecondaryKey = requestOptions.extra['usedSecondaryKey'] ?? false;

    final statusCode = err.response?.statusCode;
    final isQuotaOrKeyError = statusCode == 429 || statusCode == 403;

    if (isQuotaOrKeyError && !usedSecondaryKey && AppConfig.apiKeySecondary.isNotEmpty) {
      requestOptions.extra['usedSecondaryKey'] = true;
      requestOptions.headers['X-RapidAPI-Key'] = AppConfig.apiKeySecondary;

      debugPrint('RETRY - switched to secondary key: ${requestOptions.path}');

      try {
        final response = await dio.fetch(requestOptions);
        return handler.resolve(response);
      } on DioException catch (retryError) { return super.onError(retryError, handler); }
    }

    final shouldRetry = err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.connectionError;

    if (shouldRetry && retryCount < maxRetries) {
      retryCount++;
      requestOptions.extra['retryCount'] = retryCount;

      debugPrint('RETRY: Attempt #$retryCount/$maxRetries -> ${requestOptions.path}');

      await Future.delayed(retryInterval);

      try {
        final response = await dio.fetch(requestOptions);
        return handler.resolve(response);
      } on DioException catch (retryError) { return super.onError(retryError, handler); }
    }

    return super.onError(err, handler);
  }
}
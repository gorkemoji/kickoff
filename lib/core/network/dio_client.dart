import 'package:dio/dio.dart';
import 'package:kickoff/app/common/constant/app_config.dart';
import 'package:kickoff/core/network/interceptor/error_interceptor.dart';
import 'package:kickoff/core/network/interceptor/logging_interceptor.dart';
import 'package:kickoff/core/network/interceptor/retry_interceptor.dart';

class DioClient {
  static final DioClient _instance = DioClient._internal();
  factory DioClient() => _instance;

  final Dio dio;

  DioClient._internal()
    : dio = Dio(
        BaseOptions(
          baseUrl: AppConfig.apiBaseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
          headers: {
            'X-RapidAPI-Key': AppConfig.apiKey,
            'X-RapidAPI-Host': AppConfig.apiHost,
          },
        ),
      ) {
    dio.interceptors.addAll([
      LoggingInterceptor(),
      RetryInterceptor(dio: dio), // bağımsız olsun diye dio yollandı
      ErrorInterceptor(),
    ]);
  }
}
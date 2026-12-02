import 'package:dio/dio.dart';
import '../constant/app_config.dart';

class DioClient {
  final Dio dio;

  DioClient() : dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.apiBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'X-RapidAPI-Key': AppConfig.apiKey,
        'X-RapidAPI-Host': AppConfig.apiHost,
      },
    ),
  );
}
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static bool get isMockMode => dotenv.env['MOCK_MODE']?.toLowerCase() == 'true';
  static String get rapidApiBaseUrl => dotenv.env['RAPID_API_BASE_URL'] ?? '';
  static String get rapidApiHost => dotenv.env['RAPID_API_HOST'] ?? '';
  static String get rapidApiKey => dotenv.env['RAPID_API_KEY'] ?? '';
}
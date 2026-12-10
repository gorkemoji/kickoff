import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static bool get isMockMode => dotenv.env['MOCK_MODE']?.toLowerCase() == 'false';
  static String get apiBaseUrl => dotenv.env['API_BASE_URL'] ?? '';
  static String get apiHost => dotenv.env['API_HOST'] ?? '';
  static String get apiKey => dotenv.env['API_KEY'] ?? '';
  static String get apiKeySecondary => dotenv.env['API_KEY_SECONDARY'] ?? '';

  // canlı maçların periyodik otomatik yenileme süresi
  static Duration get liveRefreshInterval => const Duration(seconds: 60);
}
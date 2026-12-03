import 'package:kickoff/core/storage/hive_client.dart';

class AppStorage {
  static const String _boxName = 'app_settings_box';
  static const String _onboardingKey = 'is_onboarding_completed';

  static Future<bool> isOnboardingCompleted() async {
    final box = await HiveClient.getBox(_boxName);
    return (box.get(_onboardingKey, defaultValue: false) as bool?) ?? false;
  }

  static Future<void> setOnboardingCompleted() async {
    final box = await HiveClient.getBox(_boxName);
    await box.put(_onboardingKey, true);
  }
}
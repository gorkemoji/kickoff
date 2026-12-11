import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:kickoff/app/feature/auth/auth_wrapper.dart';
import 'package:kickoff/app/feature/onboarding/presentation/view/onboarding_view.dart';
import 'package:kickoff/core/storage/app_storage.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:material_ui/material_ui.dart';

mixin SplashMixin {
  Future<void> handleSplashNavigation(BuildContext context, Duration duration) async {
    FlutterNativeSplash.remove();
    await Future.delayed(duration);
    if (!context.mounted) return;

    final isOnboardingCompleted = await AppStorage.isOnboardingCompleted();
    if (!context.mounted) return;

    if (isOnboardingCompleted) {
      NavigatorUtil.pushReplacementCircularReveal(context, const AuthWrapper());
    } else {
      NavigatorUtil.pushReplacementCircularReveal(context, const OnboardingView());
    }
  }
}
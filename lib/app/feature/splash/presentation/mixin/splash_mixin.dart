import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:kickoff/app/feature/matches/presentation/view/match_list_screen.dart';
import 'package:kickoff/app/feature/splash/presentation/view/splash_screen.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:material_ui/material_ui.dart';

mixin SplashMixin on State<SplashScreen> {
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();
    FlutterNativeSplash.remove();
  }

  void onLottieLoaded(Duration duration) {
    if (_hasNavigated) return;
    _hasNavigated = true;

    Future.delayed(duration, () {
      if (!mounted) return;
      NavigatorUtil.pushReplacement(context, const MatchListScreen());
    });
  }
}
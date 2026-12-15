import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/auth/auth_wrapper.dart';
import 'package:kickoff/app/feature/onboarding/presentation/view/onboarding_view.dart';
import 'package:kickoff/app/feature/splash/presentation/cubit/splash_cubit.dart';
import 'package:kickoff/core/constant/app_assets.dart';
import 'package:kickoff/core/model/base_app_bar_model.dart';
import 'package:kickoff/core/util/media_query_util.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SplashCubit>()..initializeApp(),
      child: BaseScaffold(
        withSafeArea: false,
        extendBodyBehindAppBar: true,
        extendBody: true,
        appBar: const BaseAppBar(model: BaseAppBarModel()),
        body: BlocListener<SplashCubit, SplashState>(
          listener: (context, state) {
            if (state is SplashCompleted) {
              if (state.isOnboardingCompleted) {
                NavigatorUtil.pushReplacementCircularReveal(context, const AuthWrapper());
              } else {
                NavigatorUtil.pushReplacementCircularReveal(context, const OnboardingView());
              }
            }
          },
          child: Center(
            child: Lottie.asset(
              AppAssets.splashAnimation,
              fit: BoxFit.contain,
              width: MediaQueryUtil.getDeviceWidth(context),
              height: MediaQueryUtil.getDeviceHeight(context),
            ),
          ),
        ),
      ),
    );
  }
}
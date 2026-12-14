import 'package:kickoff/app/feature/splash/presentation/mixin/splash_mixin.dart';
import 'package:kickoff/core/constant/app_assets.dart';
import 'package:kickoff/core/util/media_query_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';

class SplashView extends StatelessWidget with SplashMixin {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      withSafeArea: false,
      extendBodyBehindAppBar: true,
      extendBody: true,
      appBar: const BaseAppBar(),
      body: Center(
        child: Lottie.asset(
          AppAssets.splashAnimation,
          fit: BoxFit.contain,
          width: MediaQueryUtil.getDeviceWidth(context),
          height: MediaQueryUtil.getDeviceHeight(context),
          onLoaded: (composition) => handleSplashNavigation(context, composition.duration),
        ),
      ),
    );
  }
}
import 'package:kickoff/app/feature/splash/presentation/mixin/splash_mixin.dart';
import 'package:kickoff/core/constant/app_assets.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/core/util/media_query_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SplashMixin {
  @override
  Widget build(BuildContext context) {
    return BaseScaffold(withSafeArea: false,
      extendBodyBehindAppBar: true,
      extendBody: true,
      appBar: const BaseAppBar(),
      backgroundColor: AppColors.bgDark,
      body: Center(
        child: Lottie.asset(
          AppAssets.splashAnimation,
          fit: BoxFit.contain,
          width: MediaQueryUtil.getDeviceWidth(context),
          height: MediaQueryUtil.getDeviceHeight(context),
          onLoaded: (composition) => onLottieLoaded(composition.duration),
        ),
      ),
    );
  }
}
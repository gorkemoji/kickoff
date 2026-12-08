import 'package:kickoff/app/feature/auth/auth_wrapper.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/media_query_util.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_button.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(backgroundColor: AppColors.bgDark, extendBodyBehindAppBar: true,
      appBar: BaseAppBar(backgroundColor: Colors.transparent, leadingWidth: 72,
        leading: Image.asset('assets/images/app_icon.png', fit: BoxFit.contain).paddingOnly(left: 16),
        actions: const [],
      ),
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset('assets/images/onboarding.jpeg', fit: BoxFit.cover)),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
                  colors: [
                    Colors.black,
                    Colors.black87,
                    Colors.black54,
                    Colors.transparent,
                  ],
                  stops: [0.0, 0.25, 0.75, 1.0],
                ),
              ),
            ),
          ),
          Align(alignment: .bottomCenter,
            child: IgnorePointer(
              child: LiquidGlassScrollEdge(
                edge: .bottom,
                height: MediaQueryUtil.getDeviceHeight(context) * 0.35,
              ),
            ),
          ),
          Positioned.fill(
            child: SafeArea(
              child: Column(
                children: [
                  Center(child: Image.asset('assets/images/app_icon.png', width: 64, height: 64)).paddingOnly(top: 24),
                  const Spacer(),
                  Text('Live Scores &\nDetailed Match Tracking', textAlign: TextAlign.center, style: AppTypography.s24W800),
                  const SizedBox(height: 12),
                  Text('Track matches and live scores for your favorite teams instantly with lock screen Live Activities.',
                    textAlign: TextAlign.center, style: AppTypography.s14W400,
                  ).paddingSymmetric(horizontal: 24),
                  const Spacer(),
                  SizedBox(width: double.infinity,
                    child: BaseButton(
                      color: AppColors.accent, titleColor: Colors.black,
                      enableGlow: true, shadowColor: AppColors.accent, borderRadius: 16, title: 'Get Started',
                      onTap: () => NavigatorUtil.pushReplacementCircularReveal(context, const AuthWrapper()),
                    ),
                  ).paddingSymmetric(horizontal: 20),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
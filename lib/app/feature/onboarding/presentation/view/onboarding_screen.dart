import 'package:kickoff/app/feature/auth/auth_wrapper.dart';
import 'package:kickoff/core/constant/app_assets.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_ratios.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/media_query_util.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_button.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:kickoff/core/widget/language_switch_widget.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      backgroundImage: const DecorationImage(image: AssetImage(AppAssets.onboardingImage), fit: BoxFit.cover),
      extendBodyBehindAppBar: true,
      appBar: BaseAppBar(actions: const [LanguageSwitchWidget()],
        leading: Image.asset(AppAssets.appIcon, fit: BoxFit.contain).paddingOnly(left: AppSpacing.md.value),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(begin: .topCenter, end: .bottomCenter,
                  colors: [Colors.black87, Colors.black54, Colors.transparent],
                  stops: [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: IgnorePointer(
              child: LiquidGlassScrollEdge(edge: .bottom,
                height: MediaQueryUtil.getDeviceHeight(context) * AppRatios.mdSm.value,
              ),
            ),
          ),
          Positioned.fill(
            child: SafeArea(
              child: Column(mainAxisAlignment: .end, crossAxisAlignment: .start,
                children: [
                  Text(context.locale.onboardingTitle, textAlign: .start,
                    style: AppTypography.s24W800,
                  ),
                  AppSpacing.md.vertical,
                  Text(context.locale.onboardingSubtitle, textAlign: .start,
                    style: AppTypography.s14W400,
                  ),
                  AppSpacing.xxl.vertical,
                  SizedBox(width: .infinity,
                    child: BaseButton(color: AppColors.accent, titleColor: Colors.black,
                      borderRadius: AppBorderRadius.medium.value, title: context.locale.getStarted,
                      onTap: () => NavigatorUtil.pushReplacementCircularReveal(context, const AuthWrapper()),
                    ),
                  ),
                ],
              ).paddingSymmetric(horizontal: AppSpacing.xl.value),
            ),
          ),
        ],
      ),
    );
  }
}
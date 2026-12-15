import 'package:kickoff/app/common/widget/language_switch_widget.dart';
import 'package:kickoff/app/feature/onboarding/presentation/widget/onboarding_body.dart';
import 'package:kickoff/core/constant/app_assets.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/model/base_app_bar_model.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      backgroundImage: const DecorationImage(
        fit: BoxFit.cover,
        image: AssetImage(AppAssets.onboardingImage),
      ),
      extendBodyBehindAppBar: true,
      appBar: BaseAppBar(
        model: BaseAppBarModel(
          actions: const [LanguageSwitchWidget()],
          leading: Image.asset(
            AppAssets.appIcon,
            fit: BoxFit.contain,
          ).paddingOnly(left: AppSpacing.md.value),
        ),
      ),
      body: const OnboardingBody(),
    );
  }
}
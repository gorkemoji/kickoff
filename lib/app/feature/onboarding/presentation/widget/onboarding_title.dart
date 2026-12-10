import 'package:kickoff/app/feature/auth/auth_wrapper.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/app/common/widget/base_button.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingTitle extends StatelessWidget {
  const OnboardingTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(mainAxisAlignment: .end, crossAxisAlignment: .start,
        children: [
          Text(context.locale.onboardingTitle, textAlign: .start, style: AppTypography.s24W800),
          AppSpacing.md.vertical,
          Text(context.locale.onboardingSubtitle, textAlign: .start, style: AppTypography.s14W400),
          AppSpacing.xxl.vertical,
          SizedBox(width: .infinity,
            child: BaseButton(color: AppColors.accent, titleColor: Colors.black,
              borderRadius: AppBorderRadius.medium.value, title: context.locale.getStarted,
              onTap: () => NavigatorUtil.pushReplacementCircularReveal(context, const AuthWrapper()),
            ),
          ),
        ],
      ).paddingSymmetric(horizontal: AppSpacing.xl.value),
    );
  }
}
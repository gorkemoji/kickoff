import 'package:kickoff/app/feature/auth/auth_wrapper.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/storage/app_storage.dart';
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
          Text(context.locale.onboardingTitle, textAlign: .start, style: AppTypography.s32WBold),
          AppSpacing.md.vertical,
          Text(context.locale.onboardingSubtitle, textAlign: .start, style: AppTypography.s16W600),
          AppSpacing.xl.vertical,
          SizedBox(width: .infinity,
            child: BaseButton(borderRadius: AppBorderRadius.medium.value,
              title: context.locale.getStarted,
              onTap: () async {
                await AppStorage.setOnboardingCompleted();
                if (!context.mounted) return;
                NavigatorUtil.pushReplacementCircularReveal(context, const AuthWrapper());
              },
            ),
          ),
        ],
      ).paddingSymmetric(horizontal: AppSpacing.xl.value),
    );
  }
}
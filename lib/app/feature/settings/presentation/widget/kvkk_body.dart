import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class KvkkBody extends StatelessWidget {
  const KvkkBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Container(
            padding: .all(AppSpacing.lg.value),
            decoration: BoxDecoration(
              color: AppColors.darkGrey,
              borderRadius: AppBorderRadius.extraLarge.radius,
            ),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  context.locale.kvkkHeader,
                  style: AppTypography.s16W600.copyWith(color: AppColors.accent),
                ),
                AppSpacing.md.vertical,
                Text(
                  context.locale.kvkkContent,
                  style: AppTypography.s14W400.copyWith(color: Colors.white70, height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
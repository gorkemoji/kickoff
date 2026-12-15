import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class StandingHeaderRowWidget extends StatelessWidget {
  const StandingHeaderRowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.sm.value,
        vertical: AppSpacing.sm.value,
      ),
      decoration: BoxDecoration(
        color: AppColors.darkGrey,
        borderRadius: AppBorderRadius.medium.radius,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 20,
            child: Text('#', textAlign: TextAlign.center, style: AppTypography.s12W400.copyWith(color: AppColors.accent)),
          ),
          AppSpacing.xs.horizontal,
          Expanded(
            child: Text(context.locale.team.toUpperCase(), style: AppTypography.s12W400),
          ),
          SizedBox(width: 28, child: Text(context.locale.tablePlayed, textAlign: TextAlign.center, style: AppTypography.s12W400)),
          SizedBox(width: 28, child: Text(context.locale.tableWin, textAlign: TextAlign.center, style: AppTypography.s12W400)),
          SizedBox(width: 28, child: Text(context.locale.tableDraw, textAlign: TextAlign.center, style: AppTypography.s12W400)),
          SizedBox(width: 28, child: Text(context.locale.tableLoss, textAlign: TextAlign.center, style: AppTypography.s12W400)),
          SizedBox(width: 32, child: Text(context.locale.tableGD, textAlign: TextAlign.center, style: AppTypography.s12W400)),
          SizedBox(
            width: 32,
            child: Text(context.locale.tablePoints, textAlign: TextAlign.center, style: AppTypography.s12W400.copyWith(color: AppColors.accent)),
          ),
        ],
      ),
    );
  }
}
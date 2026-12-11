import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/feature/dashboard/presentation/widget/dashboard_match_card_widget.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class DashboardStackedMatchCardWidget extends StatelessWidget {
  final MatchItem match;
  final String leagueName;

  const DashboardStackedMatchCardWidget({super.key, required this.match, required this.leagueName});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Container(
          margin: EdgeInsets.only(top: 0, left: AppSpacing.xxl.value * 1.5, right: AppSpacing.xxl.value * 1.5),
          height: 140,
          decoration: BoxDecoration(
            color: AppColors.accent.withValues(alpha: 0.3),
            borderRadius: AppBorderRadius.extraLarge.radius,
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: AppSpacing.sm.value, left: AppSpacing.xxl.value, right: AppSpacing.xxl.value),
          height: 140,
          decoration: BoxDecoration(
            color: AppColors.accent.withValues(alpha: 0.5),
            borderRadius: AppBorderRadius.extraLarge.radius,
          ),
        ),
        DashboardMatchCardWidget(match: match, leagueName: leagueName).paddingOnly(top: AppSpacing.sm.value),
      ],
    ).paddingSymmetric(horizontal: AppSpacing.lg.value);
  }
}

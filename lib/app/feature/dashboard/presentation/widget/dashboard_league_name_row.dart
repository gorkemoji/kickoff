import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/feature/league_detail/presentation/view/league_detail_view.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:material_ui/material_ui.dart';

class DashboardLeagueNameRow extends StatelessWidget {
  final MatchGroup group;

  const DashboardLeagueNameRow({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Expanded(
          child: Text(
            context.locale.lastMatch,
            style: AppTypography.s16W600,
            overflow: TextOverflow.ellipsis
          )
        ),
        AppSpacing.md.vertical,
        TextButton(
          child: Text(
            context.locale.seeAll,
            style: AppTypography.s12W400.copyWith(color: AppColors.accent)
          ),
          onPressed: () => NavigatorUtil.push(context, LeagueDetailView(group: group)),
        ),
      ],
    );
  }
}
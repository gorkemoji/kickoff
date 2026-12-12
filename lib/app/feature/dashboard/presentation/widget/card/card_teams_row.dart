import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/widget/common_team_image.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class CardTeamsRow extends StatelessWidget {
  final MatchItem match;

  const CardTeamsRow({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Expanded(
          child: Column(
            children: [
              CommonTeamImage(team: match.homeTeam),
              AppSpacing.sm.vertical,
              Text(
                match.homeTeam.name.toUpperCase(),
                textAlign: .center,
                style: AppTypography.fS18W600.copyWith(color: AppColors.textSecondary),
                maxLines: 2,
                overflow: .ellipsis,
              ),
            ],
          ),
        ),
        Text('VS', style: AppTypography.fS18W600.copyWith(color: AppColors.textSecondary)),
        Expanded(
          child: Column(
            children: [
              CommonTeamImage(team: match.awayTeam),
              AppSpacing.sm.vertical,
              Text(
                match.awayTeam.name.toUpperCase(),
                textAlign: .center,
                style: AppTypography.fS18W600.copyWith(color: AppColors.textSecondary),
                maxLines: 2,
                overflow: .ellipsis,
              ),
            ],
          ),
        ),
      ],
    ).paddingAll(AppSpacing.md.value);
  }
}
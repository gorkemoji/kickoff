import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/widget/common_team_image.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';
import 'package:kickoff/app/feature/team_detail/presentation/view/team_detail_view.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/util/country_flag_util.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:material_ui/material_ui.dart';

class SearchTeamsSection extends StatelessWidget {
  final List<MatchTeam> teams;

  const SearchTeamsSection({super.key, required this.teams});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          context.locale.teams,
          style: AppTypography.s16W600.copyWith(color: AppColors.accent),
        ),
        AppSpacing.sm.vertical,
        Column(
          children: teams.map((team) {
            final flag = CountryFlagUtil.getFlagEmoji(team.country);
            return Container(
              margin: .only(bottom: AppSpacing.xs.value),
              child: InkWell(
                borderRadius: AppBorderRadius.large.radius,
                onTap: () => NavigatorUtil.push(context,
                  TeamDetailView(
                    teamId: team.id,
                    teamName: team.name,
                    teamLogo: team.logoPath,
                  ),
                ),
                child: Container(
                  padding: .all(AppSpacing.md.value),
                  decoration: BoxDecoration(
                    color: AppColors.darkGrey,
                    borderRadius: AppBorderRadius.large.radius,
                  ),
                  child: Row(
                    children: [
                      CommonTeamImage(team: team),
                      AppSpacing.md.horizontal,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text(team.name, style: AppTypography.s16W600),
                            if (team.country != null && team.country!.isNotEmpty) ...[
                              AppSpacing.xs.vertical,
                              Row(
                                children: [
                                  Text(flag, style: const TextStyle(fontSize: 12)),
                                  AppSpacing.xs.horizontal,
                                  Text(team.country!, style: AppTypography.s12W400.copyWith(color: AppColors.textPrimary)),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white38, size: 16),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        AppSpacing.lg.vertical,
      ],
    );
  }
}
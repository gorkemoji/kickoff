import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';
import 'package:kickoff/app/feature/team_detail/presentation/view/team_detail_screen.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:kickoff/core/extension/color_extension.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';

class MatchHeaderTeamWidget extends StatelessWidget {
  final MatchTeam team;

  const MatchHeaderTeamWidget({super.key, required this.team});

  @override
  Widget build(BuildContext context) {
    final String logoUrl = team.logoPath != null && team.logoPath!.trim().isNotEmpty
        ? (team.logoPath!.trim().startsWith('http')
            ? team.logoPath!.trim()
            : 'https://lsm-static-prod.livescore.com/high/${team.logoPath!.trim()}')
        : '';

    final hasLogo = logoUrl.isNotEmpty;
    final teamColor = team.firstColor?.parseTeamColor();

    return InkWell(
      borderRadius: .circular(16),
      onTap: () => NavigatorUtil.push(context,
        TeamDetailScreen(teamId: team.id, teamName: team.name, teamLogo: team.logoPath),
      ),
      child: Column(mainAxisSize: MainAxisSize.min,
        children: [
          if (hasLogo)
            BaseNetworkImage(logoUrl, width: 56, height: 56, fit: BoxFit.contain,
              errorWidget: Container(width: 56, height: 56,
                decoration: BoxDecoration(color: teamColor, shape: BoxShape.circle),
                child: Center(
                  child: Text(team.name.isNotEmpty ? team.name[0].toUpperCase() : 'T', style: AppTypography.fS18W600),
                ),
              ),
            )
          else
            Container(width: 56, height: 56, decoration: BoxDecoration(color: teamColor, shape: .circle),
              child: Center(
                child: Text(team.name.isNotEmpty ? team.name[0].toUpperCase() : 'T', style: AppTypography.fS18W600),
              ),
            ),
          const SizedBox(height: 8),
          Text(team.name.toUpperCase(), textAlign: TextAlign.center,
            style: AppTypography.fS18W600, maxLines: 2, overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
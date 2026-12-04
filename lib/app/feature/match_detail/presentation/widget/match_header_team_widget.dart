import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';

class MatchHeaderTeamWidget extends StatelessWidget {
  final MatchTeam team;

  const MatchHeaderTeamWidget({super.key, required this.team});

  @override
  Widget build(BuildContext context) {
    final String logoUrl = team.logoPath != null && team.logoPath!.isNotEmpty
        ? 'https://lsm-static-prod.livescore.com/high/${team.logoPath}'
        : '';

    return Column(
      children: [
        Container(width: 56, height: 56,
          decoration: BoxDecoration(color: AppColors.darkGrey, shape: BoxShape.circle),
          child: BaseNetworkImage(logoUrl, width: 56, height: 56, fit: BoxFit.contain,
            errorWidget: Center(
              child: Text(team.name.isNotEmpty ? team.name[0].toUpperCase() : 'T',
                style: AppTypography.fS18W600.copyWith(color: AppColors.accent),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(team.name.toUpperCase(), textAlign: TextAlign.center, style: AppTypography.fS18W600,
          maxLines: 2, overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
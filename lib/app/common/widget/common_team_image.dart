import 'package:kickoff/app/common/constant/app_urls.dart';
import 'package:kickoff/app/common/widget/team_badge_placeholder.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';

class CommonTeamImage extends StatelessWidget {
  final MatchTeam team;

  const CommonTeamImage({super.key, required this.team});

  @override
  Widget build(BuildContext context) {
    return BaseNetworkImage(
      AppUrls.teamLogoHigh(team.logoPath),
      width: AppSizes.displayExtraLarge.value,
      height: AppSizes.displayExtraLarge.value,
      fit: BoxFit.contain,
      errorWidget: TeamBadgePlaceholder(
        teamName: team.name,
        abbreviation: team.abbreviation,
        firstColorHex: team.firstColor,
        size: AppSizes.displayExtraLarge.value,
      ),
    );
  }
}
import 'package:kickoff/app/feature/match_detail/presentation/widget/match_header_score_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/match_header_team_widget.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class MatchHeaderWidget extends StatelessWidget {
  final MatchItem match;

  const MatchHeaderWidget({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: MatchHeaderTeamWidget(team: match.homeTeam)),
        MatchHeaderScoreWidget(match: match).paddingSymmetric(horizontal: 12),
        Expanded(child: MatchHeaderTeamWidget(team: match.awayTeam)),
      ],
    ).paddingSymmetric(vertical: 8);
  }
}
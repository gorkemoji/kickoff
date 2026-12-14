import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';
import 'package:kickoff/app/feature/search/domain/entity/player_item.dart';
import 'package:kickoff/app/feature/search/presentation/widget/search_leagues_section.dart';
import 'package:kickoff/app/feature/search/presentation/widget/search_players_section.dart';
import 'package:kickoff/app/feature/search/presentation/widget/search_teams_section.dart';
import 'package:material_ui/material_ui.dart';

class SearchGroupSectionWidget extends StatelessWidget {
  final List<MatchTeam> teams;
  final List<MatchGroup> leagues;
  final List<PlayerItem> players;

  const SearchGroupSectionWidget({
    super.key,
    this.teams = const [],
    this.leagues = const [],
    this.players = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        if (teams.isNotEmpty) SearchTeamsSection(teams: teams),
        if (leagues.isNotEmpty) SearchLeaguesSection(leagues: leagues),
        if (players.isNotEmpty) SearchPlayersSection(players: players),
      ],
    );
  }
}
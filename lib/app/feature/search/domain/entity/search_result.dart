import 'package:equatable/equatable.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';
import 'package:kickoff/app/feature/search/domain/entity/player_item.dart';

class SearchResult extends Equatable {
  final List<MatchTeam> teams;
  final List<MatchGroup> leagues;
  final List<PlayerItem> players;

  const SearchResult({
    this.teams = const [],
    this.leagues = const [],
    this.players = const [],
  });

  bool get isEmpty => teams.isEmpty && leagues.isEmpty && players.isEmpty;

  @override
  List<Object?> get props => [teams, leagues, players];
}
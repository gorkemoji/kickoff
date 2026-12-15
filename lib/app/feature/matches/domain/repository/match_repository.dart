import 'package:kickoff/app/feature/matches/domain/entity/h2h_match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/incident_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/lineup_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/app/feature/matches/domain/entity/statistic_item.dart';

abstract class MatchRepository {
  Future<List<MatchGroup>> getMatchesByDate(String date, {bool forceRefresh = false});
  Future<List<MatchGroup>> getLiveMatches();
  Future<List<IncidentItem>> getIncidents(String matchId);
  Future<LineupItem> getLineups(String matchId);
  Future<List<StatisticItem>> getStatistics(String matchId);
  Future<List<H2hMatchItem>> getPastMatches(String matchId);
}

import 'package:kickoff/app/feature/matches/domain/entity/incident_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/lineup_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/app/feature/matches/domain/entity/statistic_item.dart';

abstract class MatchRepository {
  Future<List<MatchGroup>> getMatchesByDate(String date);
  Future<List<MatchGroup>> getLiveMatches();
  Future<List<IncidentItem>> getIncidents(String matchId);
  Future<LineupItem> getLineups(String matchId);
  Future<List<StatisticItem>> getStatistics(String matchId);
}
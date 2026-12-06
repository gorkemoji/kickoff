import 'package:kickoff/app/feature/matches/data/datasource/matches_local_datasource.dart';
import 'package:kickoff/app/feature/matches/data/datasource/matches_mock_datasource.dart';
import 'package:kickoff/app/feature/matches/data/datasource/matches_remote_datasource.dart';
import 'package:kickoff/app/feature/matches/data/model/detail/h2h_match_model.dart';
import 'package:kickoff/app/feature/matches/data/model/detail/incident_model.dart';
import 'package:kickoff/app/feature/matches/data/model/detail/lineup_model.dart';
import 'package:kickoff/app/feature/matches/data/model/detail/statistic_model.dart';
import 'package:kickoff/app/feature/matches/data/model/match_group_model.dart';
import 'package:kickoff/app/feature/matches/domain/entity/h2h_match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/incident_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/lineup_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/app/feature/matches/domain/entity/statistic_item.dart';
import 'package:kickoff/app/feature/matches/domain/repository/match_repository.dart';

class MatchRepositoryImpl implements MatchRepository {
  final MatchMockDataSource? mockDataSource;
  final MatchRemoteDataSource? remoteDataSource;
  final MatchesLocalDataSource localDataSource;
  final bool isMock;

  MatchRepositoryImpl({
    this.mockDataSource,
    this.remoteDataSource,
    required this.localDataSource,
    required this.isMock,
  });

  @override
  Future<List<MatchGroup>> getMatchesByDate(String date) async {
    final cachedJson = await localDataSource.getCachedMatches(date);
    if (cachedJson != null) return _parseStages(cachedJson);

    final Map<String, dynamic> rawJson;

    switch (isMock) {
      case true: rawJson = await mockDataSource!.getMatchesByDate(date);
      default: rawJson = await remoteDataSource!.getMatchesByDate(date);
    }

    await localDataSource.cacheMatches(date, rawJson);
    return _parseStages(rawJson);
  }

  @override
  Future<List<MatchGroup>> getLiveMatches() async {
    final Map<String, dynamic> rawJson;

    switch (isMock) {
      case true: rawJson = await mockDataSource!.getLiveMatches();
      default: rawJson = await remoteDataSource!.getLiveMatches();
    }

    final groups = _parseStages(rawJson);
    return groups.map((g) =>
      MatchGroup(
        stageId: g.stageId,
        leagueName: g.leagueName,
        country: g.country,
        countryCode: g.countryCode,
        stageCode: g.stageCode,
        badgeUrl: g.badgeUrl,
        matches: g.matches.where((m) => m.isLive).toList(),
      )
    ).where((g) => g.matches.isNotEmpty).toList();
  }

  @override
  Future<List<IncidentItem>> getIncidents(String matchId) async {
    try {
      final Map<String, dynamic> rawJson;
      switch (isMock) {
        case true: rawJson = await mockDataSource!.getIncidents(matchId);
        default: rawJson = await remoteDataSource!.getIncidents(matchId);
      }
      return IncidentModel.fromJson(rawJson);
    } catch (_) { return []; }
  }

  @override
  Future<LineupItem> getLineups(String matchId) async {
    try {
      final Map<String, dynamic> rawJson;
      switch (isMock) {
        case true: rawJson = await mockDataSource!.getLineups(matchId);
        default: rawJson = await remoteDataSource!.getLineups(matchId);
      }
      return LineupModel.fromJson(rawJson);
    } catch (_) {
      return const LineupItem(homeStarting11: [], homeSubstitutes: [], awayStarting11: [], awaySubstitutes: []);
    }
  }

  @override
  Future<List<StatisticItem>> getStatistics(String matchId) async {
    try {
      final Map<String, dynamic> rawJson;
      switch (isMock) {
        case true: rawJson = await mockDataSource!.getStatistics(matchId);
        default: rawJson = await remoteDataSource!.getStatistics(matchId);
      }
      return StatisticModel.fromJson(rawJson);
    } catch (_) { return []; }
  }

  @override
  Future<List<H2hMatchItem>> getPastMatches(String matchId) async {
    try {
      final Map<String, dynamic> rawJson;
      switch (isMock) {
        case true: rawJson = await mockDataSource!.getPastMatches(matchId);
        default: rawJson = await remoteDataSource!.getPastMatches(matchId);
      }
      return H2hMatchModel.fromJson(rawJson);
    } catch (_) { return []; }
  }

  List<MatchGroup> _parseStages(Map<String, dynamic> json) {
    final stages = json['Stages'] as List<dynamic>? ?? [];
    return stages.map((s) {
      final map = s is Map<String, dynamic> ? s : Map<String, dynamic>.from(s as Map);
      return MatchGroupModel.fromJson(map).toEntity();
    }).toList();
  }
}
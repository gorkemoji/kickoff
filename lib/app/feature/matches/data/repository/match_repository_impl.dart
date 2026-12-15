import 'package:flutter/foundation.dart';
import 'package:kickoff/app/feature/matches/data/datasource/match_detail_local_datasource.dart';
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
  final MatchDetailLocalDataSource matchDetailLocalDataSource;
  final bool isMock;

  MatchRepositoryImpl({
    this.mockDataSource,
    this.remoteDataSource,
    required this.localDataSource,
    required this.matchDetailLocalDataSource,
    required this.isMock,
  });

  @override
  Future<List<MatchGroup>> getMatchesByDate(String date, {bool forceRefresh = false}) async {
    // ekran yenilenmiyorsa önce cache bak
    if (!forceRefresh) {
      final cachedJson = await localDataSource.getCachedMatches(date);
      if (cachedJson != null) {
        debugPrint('Loaded matches list from Hive cache for date: $date');
        return _parseStages(cachedJson);
      }
    }

    // önbellekte veri yoksa veya süresi dolmuşsa api git
    if (isMock) {
      final rawJson = await mockDataSource!.getMatchesByDate(date);
      await localDataSource.cacheMatches(date, rawJson);
      return _parseStages(rawJson);
    } else {
      try {
        debugPrint('Fetching matches from API for date: $date');
        final rawJson = await remoteDataSource!.getMatchesByDate(date);
        await localDataSource.cacheMatches(date, rawJson);
        return _parseStages(rawJson);
      } catch (e) {
        debugPrint('Live API fetch error for $date: $e. Checking backup cache...');
        final cachedJson = await localDataSource.getCachedMatches(date);
        if (cachedJson != null) return _parseStages(cachedJson);

        final rawJson = await mockDataSource!.getMatchesByDate(date);
        return _parseStages(rawJson);
      }
    }
  }

  @override
  Future<List<MatchGroup>> getLiveMatches() async {
    Map<String, dynamic> rawJson;

    if (isMock) {
      rawJson = await mockDataSource!.getLiveMatches();
    } else {
      try {
        rawJson = await remoteDataSource!.getLiveMatches();
      } catch (_) {
        rawJson = await mockDataSource!.getLiveMatches();
      }
    }

    final groups = _parseStages(rawJson);
    return groups
        .map(
          (g) => MatchGroup(
            stageId: g.stageId,
            leagueName: g.leagueName,
            country: g.country,
            countryCode: g.countryCode,
            stageCode: g.stageCode,
            badgeUrl: g.badgeUrl,
            matches: g.matches.where((m) => m.isLive).toList(),
          ),
        )
        .where((g) => g.matches.isNotEmpty)
        .toList();
  }

  @override
  Future<List<IncidentItem>> getIncidents(String matchId, {bool isLive = false}) async {
    try {
      final cachedData = await matchDetailLocalDataSource.getCachedDetail(
        type: 'incidents',
        matchId: matchId,
        isLive: isLive,
      );

      if (cachedData != null) {
        debugPrint('Loaded incidents from Hive cache for matchId: $matchId');
        if (cachedData is Map<String, dynamic>) {
          return IncidentModel.fromJson(cachedData);
        } else if (cachedData is Map) {
          return IncidentModel.fromJson(Map<String, dynamic>.from(cachedData));
        }
      }

      final Map<String, dynamic> rawJson;
      if (isMock) {
        rawJson = await mockDataSource!.getIncidents(matchId);
      } else {
        rawJson = await remoteDataSource!.getIncidents(matchId);
      }
      await matchDetailLocalDataSource.cacheDetail(
        type: 'incidents',
        matchId: matchId,
        rawData: rawJson,
      );
      return IncidentModel.fromJson(rawJson);
    } catch (_) {
      return [];
    }
  }

  @override
  Future<LineupItem> getLineups(String matchId, {bool isLive = false}) async {
    try {
      final cachedData = await matchDetailLocalDataSource.getCachedDetail(
        type: 'lineups',
        matchId: matchId,
        isLive: isLive,
      );

      if (cachedData != null) {
        debugPrint('Loaded lineups from Hive cache for matchId: $matchId');
        if (cachedData is Map<String, dynamic>) {
          return LineupModel.fromJson(cachedData);
        } else if (cachedData is Map) {
          return LineupModel.fromJson(Map<String, dynamic>.from(cachedData));
        }
      }

      final Map<String, dynamic> rawJson;
      if (isMock) {
        rawJson = await mockDataSource!.getLineups(matchId);
      } else {
        rawJson = await remoteDataSource!.getLineups(matchId);
      }
      await matchDetailLocalDataSource.cacheDetail(
        type: 'lineups',
        matchId: matchId,
        rawData: rawJson,
      );
      return LineupModel.fromJson(rawJson);
    } catch (_) {
      return const LineupItem(
        homeStarting11: [],
        homeSubstitutes: [],
        awayStarting11: [],
        awaySubstitutes: [],
      );
    }
  }

  @override
  Future<List<StatisticItem>> getStatistics(String matchId, {bool isLive = false}) async {
    try {
      final cachedData = await matchDetailLocalDataSource.getCachedDetail(
        type: 'statistics',
        matchId: matchId,
        isLive: isLive,
      );

      if (cachedData != null) {
        debugPrint('Loaded statistics from Hive cache for matchId: $matchId');
        if (cachedData is Map<String, dynamic>) {
          return StatisticModel.fromJson(cachedData);
        } else if (cachedData is Map) {
          return StatisticModel.fromJson(Map<String, dynamic>.from(cachedData));
        }
      }

      final Map<String, dynamic> rawJson;
      if (isMock) {
        rawJson = await mockDataSource!.getStatistics(matchId);
      } else {
        rawJson = await remoteDataSource!.getStatistics(matchId);
      }
      await matchDetailLocalDataSource.cacheDetail(
        type: 'statistics',
        matchId: matchId,
        rawData: rawJson,
      );
      return StatisticModel.fromJson(rawJson);
    } catch (_) {
      return [];
    }
  }

  @override
  Future<List<H2hMatchItem>> getPastMatches(String matchId) async {
    try {
      final cachedData = await matchDetailLocalDataSource.getCachedDetail(
        type: 'past_matches',
        matchId: matchId,
        isLive: false,
      );

      if (cachedData != null) {
        debugPrint('Loaded past_matches from Hive cache for matchId: $matchId');
        if (cachedData is Map<String, dynamic>) {
          return H2hMatchModel.fromJson(cachedData);
        } else if (cachedData is Map) {
          return H2hMatchModel.fromJson(Map<String, dynamic>.from(cachedData));
        }
      }

      final Map<String, dynamic> rawJson;
      if (isMock) {
        rawJson = await mockDataSource!.getPastMatches(matchId);
      } else {
        rawJson = await remoteDataSource!.getPastMatches(matchId);
      }
      await matchDetailLocalDataSource.cacheDetail(
        type: 'past_matches',
        matchId: matchId,
        rawData: rawJson,
      );
      return H2hMatchModel.fromJson(rawJson);
    } catch (_) {
      return [];
    }
  }

  List<MatchGroup> _parseStages(Map<String, dynamic> json) {
    final stages = json['Stages'] as List<dynamic>? ?? [];
    return stages.map((s) {
      final map = s is Map<String, dynamic> ? s : Map<String, dynamic>.from(s as Map);
      return MatchGroupModel.fromJson(map).toEntity();
    }).toList();
  }
}

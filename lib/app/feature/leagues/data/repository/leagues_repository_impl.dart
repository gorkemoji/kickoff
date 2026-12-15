import 'package:flutter/foundation.dart';
import 'package:kickoff/app/feature/leagues/data/datasource/leagues_local_datasource.dart';
import 'package:kickoff/app/feature/leagues/data/datasource/leagues_mock_datasource.dart';
import 'package:kickoff/app/feature/leagues/data/datasource/leagues_remote_datasource.dart';
import 'package:kickoff/app/feature/leagues/domain/repository/leagues_repository.dart';
import 'package:kickoff/app/feature/matches/data/model/match_group_model.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';

class LeaguesRepositoryImpl implements LeaguesRepository {
  final LeaguesMockDataSource mockDataSource;
  final LeaguesRemoteDataSource remoteDataSource;
  final LeaguesLocalDataSource localDataSource;
  final bool isMock;

  LeaguesRepositoryImpl({
    required this.mockDataSource,
    required this.remoteDataSource,
    required this.localDataSource,
    required this.isMock,
  });

  @override
  Future<List<MatchGroup>> getPopularLeagues({bool forceRefresh = false}) async {
    // 1. Check 1-Hour Hive Disk Cache
    if (!forceRefresh) {
      final cachedJson = await localDataSource.getCachedPopularLeagues();
      if (cachedJson != null) {
        debugPrint('Loaded popular leagues from Hive cache (1-Hour TTL).');
        return _parseStages(cachedJson);
      }
    }

    // 2. Fetch from Mock or Remote API
    if (isMock) {
      final rawJson = await mockDataSource.getPopularLeaguesRaw();
      await localDataSource.cachePopularLeagues(rawJson);
      return _parseStages(rawJson);
    } else {
      try {
        debugPrint('Fetching popular leagues from remote API...');
        final rawJson = await remoteDataSource.getPopularLeaguesRaw();
        await localDataSource.cachePopularLeagues(rawJson);
        return _parseStages(rawJson);
      } catch (e) {
        debugPrint('Remote popular leagues fetch error ($e), fallback to cache/mock...');
        final cachedJson = await localDataSource.getCachedPopularLeagues();
        if (cachedJson != null) return _parseStages(cachedJson);

        final rawJson = await mockDataSource.getPopularLeaguesRaw();
        return _parseStages(rawJson);
      }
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
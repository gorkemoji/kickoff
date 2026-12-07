import 'package:flutter/foundation.dart';
import 'package:kickoff/app/feature/team_detail/data/datasource/team_detail_local_datasource.dart';
import 'package:kickoff/app/feature/team_detail/data/datasource/team_detail_mock_datasource.dart';
import 'package:kickoff/app/feature/team_detail/data/datasource/team_detail_remote_datasource.dart';
import 'package:kickoff/app/feature/team_detail/data/model/team_detail_model.dart';
import 'package:kickoff/app/feature/team_detail/domain/entity/team_detail_item.dart';
import 'package:kickoff/app/feature/team_detail/domain/repository/team_detail_repository.dart';

class TeamDetailRepositoryImpl implements TeamDetailRepository {
  final TeamDetailLocalDataSource localDataSource;
  final TeamDetailMockDataSource? mockDataSource;
  final TeamDetailRemoteDataSource? remoteDataSource;
  final bool isMock;

  TeamDetailRepositoryImpl({required this.localDataSource, this.mockDataSource,
    this.remoteDataSource, required this.isMock,
  });

  @override
  Future<TeamDetailItem> getTeamDetail(String teamId) async {
    Map<String, dynamic>? rawJson = await localDataSource.getCachedTeamDetail(teamId);

    if (rawJson == null) {
      if (isMock) { rawJson = await mockDataSource!.getTeamDetail(teamId); }
      else {
        try {
          final res = await remoteDataSource!.getTeamDetail(teamId);
          if (res.containsKey('Stages') && res['Stages'] is List && (res['Stages'] as List).isNotEmpty) {
            rawJson = res;
          } else { rawJson = await mockDataSource!.getTeamDetail(teamId); }
        } catch (_) { rawJson = await mockDataSource!.getTeamDetail(teamId); }
      }
      await localDataSource.cacheTeamDetail(teamId, rawJson);
    }

    return await compute(parseTeamDetailJson, rawJson);
  }
}
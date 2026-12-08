import 'package:kickoff/app/feature/league_detail/data/datasource/league_detail_mock_datasource.dart';
import 'package:kickoff/app/feature/league_detail/data/datasource/league_detail_remote_datasource.dart';
import 'package:kickoff/app/feature/league_detail/data/model/standing_model.dart';
import 'package:kickoff/app/feature/league_detail/domain/entity/standing_item.dart';
import 'package:kickoff/app/feature/league_detail/domain/repository/league_detail_repository.dart';

class LeagueDetailRepositoryImpl implements LeagueDetailRepository {
  final LeagueDetailMockDataSource? mockDataSource;
  final LeagueDetailRemoteDataSource? remoteDataSource;
  final bool isMock;

  LeagueDetailRepositoryImpl({this.mockDataSource, this.remoteDataSource, required this.isMock});

  @override
  Future<List<StandingItem>> getLeagueTable({required String compId, String? ccd, String? scd}) async {
    try {
      final Map<String, dynamic> rawJson;
      if (isMock) { rawJson = await mockDataSource!.getLeagueTable(compId); }
      else { rawJson = await remoteDataSource!.getLeagueTable(compId: compId, ccd: ccd, scd: scd); }
      return StandingModel.fromJson(rawJson);
    } catch (_) { return []; }
  }
}
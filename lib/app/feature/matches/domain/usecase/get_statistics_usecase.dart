import 'package:kickoff/app/feature/matches/domain/entity/statistic_item.dart';
import 'package:kickoff/app/feature/matches/domain/repository/match_repository.dart';

class GetStatisticsUseCase {
  final MatchRepository _repository;
  const GetStatisticsUseCase(this._repository);

  Future<List<StatisticItem>> call(String matchId, {bool isLive = false}) =>
      _repository.getStatistics(matchId, isLive: isLive);
}

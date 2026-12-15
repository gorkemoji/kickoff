import 'package:kickoff/app/feature/leagues/domain/repository/leagues_repository.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';

class GetPopularLeaguesUseCase {
  final LeaguesRepository _repository;

  GetPopularLeaguesUseCase(this._repository);

  Future<List<MatchGroup>> call({bool forceRefresh = false}) async {
    return await _repository.getPopularLeagues(forceRefresh: forceRefresh);
  }
}
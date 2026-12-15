import 'package:kickoff/app/feature/matches/domain/entity/h2h_match_item.dart';
import 'package:kickoff/app/feature/matches/domain/repository/match_repository.dart';

class GetPastMatchesUseCase {
  final MatchRepository _repository;
  const GetPastMatchesUseCase(this._repository);

  Future<List<H2hMatchItem>> call(String matchId) => _repository.getPastMatches(matchId);
}
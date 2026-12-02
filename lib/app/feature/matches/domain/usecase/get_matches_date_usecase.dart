import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/app/feature/matches/domain/repository/match_repository.dart';

class GetMatchesByDateUseCase { // tarihe göre maçları alma kuralı
  final MatchRepository _repository;
  const GetMatchesByDateUseCase(this._repository);

  Future<List<MatchGroup>> call(String date) => _repository.getMatchesByDate(date);
}
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/app/feature/matches/domain/repository/match_repository.dart';

class GetLiveMatchesUseCase { // canlı maçları alma kuralı
  final MatchRepository _repository;
  const GetLiveMatchesUseCase(this._repository);

  Future<List<MatchGroup>> call() => _repository.getLiveMatches();
}
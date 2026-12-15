import 'package:kickoff/app/feature/matches/domain/entity/lineup_item.dart';
import 'package:kickoff/app/feature/matches/domain/repository/match_repository.dart';

class GetLineupsUseCase {
  final MatchRepository _repository;
  const GetLineupsUseCase(this._repository);

  Future<LineupItem> call(String matchId, {bool isLive = false}) =>
      _repository.getLineups(matchId, isLive: isLive);
}

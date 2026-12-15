import 'package:kickoff/app/feature/matches/domain/entity/incident_item.dart';
import 'package:kickoff/app/feature/matches/domain/repository/match_repository.dart';

class GetIncidentsUseCase {
  final MatchRepository _repository;
  const GetIncidentsUseCase(this._repository);

  Future<List<IncidentItem>> call(String matchId, {bool isLive = false}) =>
      _repository.getIncidents(matchId, isLive: isLive);
}

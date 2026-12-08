import 'package:kickoff/app/feature/league_detail/domain/entity/standing_item.dart';
import 'package:kickoff/app/feature/league_detail/domain/repository/league_detail_repository.dart';

class GetLeagueTableUseCase {
  final LeagueDetailRepository _repository;
  const GetLeagueTableUseCase(this._repository);

  Future<List<StandingItem>> call({required String compId, String? ccd, String? scd}) =>
      _repository.getLeagueTable(compId: compId, ccd: ccd, scd: scd);
}
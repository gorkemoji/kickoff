import 'package:kickoff/app/feature/team_detail/domain/entity/team_detail_item.dart';
import 'package:kickoff/app/feature/team_detail/domain/repository/team_detail_repository.dart';

class GetTeamDetailUseCase {
  final TeamDetailRepository _repository;
  const GetTeamDetailUseCase(this._repository);

  Future<TeamDetailItem> call(String teamId) => _repository.getTeamDetail(teamId);
}
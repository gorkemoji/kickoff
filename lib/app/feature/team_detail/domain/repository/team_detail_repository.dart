import 'package:kickoff/app/feature/team_detail/domain/entity/team_detail_item.dart';

abstract class TeamDetailRepository {
  Future<TeamDetailItem> getTeamDetail(String teamId);
}
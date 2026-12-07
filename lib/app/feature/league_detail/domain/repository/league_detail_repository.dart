import 'package:kickoff/app/feature/league_detail/domain/entity/standing_item.dart';

abstract class LeagueDetailRepository {
  Future<List<StandingItem>> getLeagueTable(String compId);
}

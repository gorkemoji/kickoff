import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';

abstract class LeaguesRepository {
  Future<List<MatchGroup>> getPopularLeagues({bool forceRefresh = false});
}
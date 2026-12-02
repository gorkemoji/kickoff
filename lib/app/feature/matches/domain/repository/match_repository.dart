import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';

abstract class MatchRepository { // dışarıya verilen maç siparişi, verinin nereden geleceğini bilmez, sözleşme
  Future<List<MatchGroup>> getMatchesByDate(String date); // YYYYMMDD formatı
  Future<List<MatchGroup>> getLiveMatches();
}
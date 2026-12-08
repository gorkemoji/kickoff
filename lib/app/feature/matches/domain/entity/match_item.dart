import 'package:equatable/equatable.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';

class MatchItem extends Equatable { // bir maçın verileri
  final String id; // Eid
  final MatchTeam homeTeam;
  final MatchTeam awayTeam;
  final String? leagueName;
  final int? homeScore; // Tr1
  final int? awayScore; // Tr2
  final int? homePenaltyScore; // Trp1
  final int? awayPenaltyScore; // Trp2
  final MatchStatus status;
  final String statusDescription; // '45'', 'HT', 'FT', '19:45' (Eps)
  final DateTime? startTime; // Esd

  const MatchItem({
    required this.id,
    this.leagueName,
    required this.homeTeam,
    required this.awayTeam,
    this.homeScore,
    this.awayScore,
    this.homePenaltyScore,
    this.awayPenaltyScore,
    required this.status,
    required this.statusDescription,
    this.startTime,
  });

  bool get isLive => status == MatchStatus.live;

  @override
  List<Object?> get props => [
    id,
    leagueName,
    homeTeam,
    awayTeam,
    homeScore,
    awayScore,
    homePenaltyScore,
    awayPenaltyScore,
    status,
    statusDescription,
    startTime,
  ];
}
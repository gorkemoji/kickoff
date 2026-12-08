import 'package:equatable/equatable.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';

class MatchItem extends Equatable { // bir maçın verileri
  final String id; // Eid
  final MatchTeam homeTeam;
  final MatchTeam awayTeam;
  final String? leagueName;
  final String? roundInfo;
  final int? homeScore;
  final int? awayScore;
  final int? homePenaltyScore;
  final int? awayPenaltyScore;
  final MatchStatus status;
  final String statusDescription; // '45'', 'HT', 'FT', '19:45' (Eps)
  final DateTime? startTime; // Esd

  const MatchItem({required this.id, required this.homeTeam,
    required this.awayTeam,
    this.leagueName,
    this.roundInfo,
    this.homeScore,
    this.awayScore,
    this.homePenaltyScore,
    this.awayPenaltyScore,
    required this.status,
    required this.statusDescription,
    this.startTime,
  });

  bool get isLive => status == MatchStatus.live;

  String get weekTitle => (roundInfo != null && roundInfo!.trim().isNotEmpty)
      ? 'Week ${roundInfo!.trim()}'
      : '';

  @override
  List<Object?> get props => [
    id, leagueName, roundInfo, homeTeam, awayTeam,
    homeScore, awayScore, homePenaltyScore, awayPenaltyScore,
    status, statusDescription, startTime,
  ];
}
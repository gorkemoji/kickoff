import 'package:equatable/equatable.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';

class MatchItem extends Equatable {
  final String id;
  final MatchTeam homeTeam;
  final MatchTeam awayTeam;
  final String? leagueName;
  final String? roundInfo;
  final int? homeScore;
  final int? awayScore;
  final int? homePenaltyScore;
  final int? awayPenaltyScore;
  final MatchStatus status;
  final String statusDescription;
  final DateTime? startTime;

  const MatchItem({
    required this.id,
    required this.homeTeam,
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

  bool get hasRoundInfo => roundInfo != null && roundInfo!.trim().isNotEmpty;

  @override
  List<Object?> get props => [
        id,
        leagueName,
        roundInfo,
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

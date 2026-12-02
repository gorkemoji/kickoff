import 'package:equatable/equatable.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';

class MatchItem extends Equatable { // bir maçın verileri
  final String id; // Eid
  final MatchTeam homeTeam;
  final MatchTeam awayTeam;
  final int? homeScore; // Tr1
  final int? awayScore; // Tr2
  final MatchStatus status;
  final String statusDescription; // '45'', 'HT', 'FT', '19:45' (Eps)
  final DateTime? startTime; // Esd

  const MatchItem({required this.id, required this.homeTeam,
    required this.awayTeam,
    this.homeScore,
    this.awayScore,
    required this.status,
    required this.statusDescription,
    this.startTime,
  });

  bool get isLive => status == MatchStatus.live;

  @override
  List<Object?> get props => [id, homeTeam, awayTeam,
    homeScore, awayScore, status, statusDescription, startTime,
  ];
}
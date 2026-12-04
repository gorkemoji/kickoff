import 'package:equatable/equatable.dart';
import 'package:kickoff/app/feature/matches/domain/entity/player_item.dart';

class LineupItem extends Equatable {
  final List<PlayerItem> homeStarting11;
  final List<PlayerItem> homeSubstitutes;
  final String? homeCoach;

  final List<PlayerItem> awayStarting11;
  final List<PlayerItem> awaySubstitutes;
  final String? awayCoach;

  const LineupItem({
    required this.homeStarting11,
    required this.homeSubstitutes,
    this.homeCoach,
    required this.awayStarting11,
    required this.awaySubstitutes,
    this.awayCoach,
  });

  @override
  List<Object?> get props => [
    homeStarting11,
    homeSubstitutes,
    homeCoach,
    awayStarting11,
    awaySubstitutes,
    awayCoach,
  ];
}
import 'package:equatable/equatable.dart';

class StandingItem extends Equatable {
  final int rank;
  final String teamName;
  final String? teamLogo;
  final int played;
  final int win;
  final int draw;
  final int loss;
  final int goalDifference;
  final int points;

  const StandingItem({
    required this.rank,
    required this.teamName,
    this.teamLogo,
    required this.played,
    required this.win,
    required this.draw,
    required this.loss,
    required this.goalDifference,
    required this.points,
  });

  @override
  List<Object?> get props => [
    rank, teamName, teamLogo, played, win,
    draw, loss, goalDifference, points,
  ];
}
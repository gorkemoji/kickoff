import 'package:equatable/equatable.dart';

class H2hMatchItem extends Equatable {
  final String id;
  final String homeTeamName;
  final String awayTeamName;
  final int homeScore;
  final int awayScore;
  final DateTime? date;
  final String? leagueName;

  const H2hMatchItem({
    required this.id,
    required this.homeTeamName,
    required this.awayTeamName,
    required this.homeScore,
    required this.awayScore,
    this.date,
    this.leagueName,
  });

  @override
  List<Object?> get props => [
    id,
    homeTeamName,
    awayTeamName,
    homeScore,
    awayScore,
    date,
    leagueName,
  ];
}
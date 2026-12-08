part of 'match_detail_cubit.dart';

abstract class MatchDetailState extends Equatable {
  const MatchDetailState();

  @override
  List<Object?> get props => [];
}

class MatchDetailInitial extends MatchDetailState { const MatchDetailInitial(); }
class MatchDetailLoading extends MatchDetailState { const MatchDetailLoading(); }

class MatchDetailLoaded extends MatchDetailState {
  final MatchItem? match;
  final List<IncidentItem> incidents;
  final LineupItem lineups;
  final List<StatisticItem> statistics;
  final List<H2hMatchItem> pastMatches;
  final int selectedTabIndex; // 0 = Incidents, 1 = Lineups, 2 = Statistics

  const MatchDetailLoaded({this.match, required this.incidents, required this.lineups,
    required this.statistics, this.pastMatches = const [],
    this.selectedTabIndex = 0,
  });

  MatchDetailLoaded copyWith({MatchItem? match, List<IncidentItem>? incidents, LineupItem? lineups,
    List<StatisticItem>? statistics,
    List<H2hMatchItem>? pastMatches,
    int? selectedTabIndex,
  }) {
    return MatchDetailLoaded(match: match ?? this.match, incidents: incidents ?? this.incidents,
      lineups: lineups ?? this.lineups, statistics: statistics ?? this.statistics,
      pastMatches: pastMatches ?? this.pastMatches,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
    );
  }

  @override
  List<Object?> get props => [match, incidents, lineups, statistics, pastMatches, selectedTabIndex];
}

class MatchDetailError extends MatchDetailState {
  final String message;
  const MatchDetailError(this.message);

  @override
  List<Object?> get props => [message];
}
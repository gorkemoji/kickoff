part of 'match_detail_cubit.dart';

abstract class MatchDetailState extends Equatable {
  const MatchDetailState();

  @override
  List<Object?> get props => [];
}

class MatchDetailInitial extends MatchDetailState { const MatchDetailInitial(); }
class MatchDetailLoading extends MatchDetailState { const MatchDetailLoading(); }

class MatchDetailLoaded extends MatchDetailState {
  final List<IncidentItem> incidents;
  final LineupItem lineups;
  final List<StatisticItem> statistics;
  final int selectedTabIndex; // 0 = Incidents, 1 = Lineups, 2 = Statistics

  const MatchDetailLoaded({
    required this.incidents,
    required this.lineups,
    required this.statistics,
    this.selectedTabIndex = 0,
  });

  MatchDetailLoaded copyWith({List<IncidentItem>? incidents, LineupItem? lineups, List<StatisticItem>? statistics,
    int? selectedTabIndex,
  }) {
    return MatchDetailLoaded(incidents: incidents ?? this.incidents, lineups: lineups ?? this.lineups,
      statistics: statistics ?? this.statistics,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
    );
  }

  @override
  List<Object?> get props => [incidents, lineups, statistics, selectedTabIndex];
}

class MatchDetailError extends MatchDetailState {
  final String message;
  const MatchDetailError(this.message);

  @override
  List<Object?> get props => [message];
}
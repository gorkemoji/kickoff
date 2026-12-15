part of 'match_detail_cubit.dart';

abstract class MatchDetailState extends Equatable {
  const MatchDetailState();

  @override
  List<Object?> get props => [];
}

class MatchDetailInitial extends MatchDetailState {
  const MatchDetailInitial();
}

class MatchDetailLoading extends MatchDetailState {
  const MatchDetailLoading();
}

class MatchDetailLoaded extends MatchDetailState {
  final MatchItem? match;
  final List<IncidentItem> incidents;
  final LineupItem lineups;
  final List<StatisticItem> statistics;
  final List<H2hMatchItem> pastMatches;
  final int selectedTabIndex; // 0 = Incidents, 1 = Lineups, 2 = Statistics
  final bool isFavorite;

  const MatchDetailLoaded({
    this.match,
    required this.incidents,
    required this.lineups,
    required this.statistics,
    this.pastMatches = const [],
    this.selectedTabIndex = 0,
    this.isFavorite = false,
  });

  MatchDetailLoaded copyWith({
    MatchItem? match,
    List<IncidentItem>? incidents,
    LineupItem? lineups,
    List<StatisticItem>? statistics,
    List<H2hMatchItem>? pastMatches,
    int? selectedTabIndex,
    bool? isFavorite,
  }) {
    return MatchDetailLoaded(
      match: match ?? this.match,
      incidents: incidents ?? this.incidents,
      lineups: lineups ?? this.lineups,
      statistics: statistics ?? this.statistics,
      pastMatches: pastMatches ?? this.pastMatches,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
        match,
        incidents,
        lineups,
        statistics,
        pastMatches,
        selectedTabIndex,
        isFavorite,
      ];
}

class MatchDetailError extends MatchDetailState {
  final String message;

  const MatchDetailError(this.message);

  @override
  List<Object?> get props => [message];
}

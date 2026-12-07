part of 'dashboard_cubit.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState { const DashboardInitial(); }
class DashboardLoading extends DashboardState { const DashboardLoading(); }

class DashboardLoaded extends DashboardState {
  final List<MatchGroup> leagueGroups;
  final List<NewsItem> newsList;
  final int selectedLeagueIndex;

  const DashboardLoaded({required this.leagueGroups, this.newsList = const [], this.selectedLeagueIndex = 0});

  MatchGroup? get selectedGroup => leagueGroups.isNotEmpty && selectedLeagueIndex < leagueGroups.length
          ? leagueGroups[selectedLeagueIndex]
          : null;

  MatchItem? get priorityMatch {
    if (selectedGroup == null || selectedGroup!.matches.isEmpty) return null;
    return selectedGroup!.matches.firstWhere(
      (m) => m.isLive,
      orElse: () => selectedGroup!.matches.first,
    );
  }

  DashboardLoaded copyWith({List<MatchGroup>? leagueGroups, List<NewsItem>? newsList, int? selectedLeagueIndex}) {
    return DashboardLoaded(leagueGroups: leagueGroups ?? this.leagueGroups,
      newsList: newsList ?? this.newsList,
      selectedLeagueIndex: selectedLeagueIndex ?? this.selectedLeagueIndex,
    );
  }

  @override
  List<Object?> get props => [leagueGroups, newsList, selectedLeagueIndex];
}

class DashboardError extends DashboardState {
  final String message;
  const DashboardError(this.message);

  @override
  List<Object?> get props => [message];
}
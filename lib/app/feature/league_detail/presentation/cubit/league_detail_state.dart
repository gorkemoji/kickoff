part of 'league_detail_cubit.dart';

abstract class LeagueDetailState extends Equatable {
  const LeagueDetailState();

  @override
  List<Object?> get props => [];
}

class LeagueDetailInitial extends LeagueDetailState { const LeagueDetailInitial(); }
class LeagueDetailLoading extends LeagueDetailState { const LeagueDetailLoading(); }

class LeagueDetailLoaded extends LeagueDetailState {
  final List<StandingItem> standings;
  final int selectedTabIndex; // 0 = Standings, 1 = Fixtures

  const LeagueDetailLoaded({required this.standings, this.selectedTabIndex = 0});

  LeagueDetailLoaded copyWith({List<StandingItem>? standings, int? selectedTabIndex}) {
    return LeagueDetailLoaded(standings: standings ?? this.standings,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
    );
  }

  @override
  List<Object?> get props => [standings, selectedTabIndex];
}

class LeagueDetailError extends LeagueDetailState {
  final String message;
  const LeagueDetailError(this.message);

  @override
  List<Object?> get props => [message];
}
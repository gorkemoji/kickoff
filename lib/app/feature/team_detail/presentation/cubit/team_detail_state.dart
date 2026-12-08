part of 'team_detail_cubit.dart';

abstract class TeamDetailState extends Equatable {
  const TeamDetailState();

  @override
  List<Object?> get props => [];
}

class TeamDetailInitial extends TeamDetailState { const TeamDetailInitial(); }
class TeamDetailLoading extends TeamDetailState { const TeamDetailLoading(); }

class TeamDetailLoaded extends TeamDetailState {
  final TeamDetailItem teamDetail;
  final int selectedTabIndex;
  final bool isFavorite;

  const TeamDetailLoaded({required this.teamDetail, this.selectedTabIndex = 0,
    this.isFavorite = false,
  });

  TeamDetailLoaded copyWith({TeamDetailItem? teamDetail, int? selectedTabIndex, bool? isFavorite}) {
    return TeamDetailLoaded(teamDetail: teamDetail ?? this.teamDetail,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [teamDetail, selectedTabIndex, isFavorite];
}

class TeamDetailError extends TeamDetailState {
  final String message;
  const TeamDetailError(this.message);

  @override
  List<Object?> get props => [message];
}
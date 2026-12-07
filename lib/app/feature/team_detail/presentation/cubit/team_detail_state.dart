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
  final int selectedTabIndex; // 0 = Son Maçlar, 1 = Gelecek Maçlar

  const TeamDetailLoaded({required this.teamDetail, this.selectedTabIndex = 0});

  TeamDetailLoaded copyWith({TeamDetailItem? teamDetail, int? selectedTabIndex}) {
    return TeamDetailLoaded(teamDetail: teamDetail ?? this.teamDetail,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
    );
  }

  @override
  List<Object?> get props => [teamDetail, selectedTabIndex];
}

class TeamDetailError extends TeamDetailState {
  final String message;
  const TeamDetailError(this.message);

  @override
  List<Object?> get props => [message];
}
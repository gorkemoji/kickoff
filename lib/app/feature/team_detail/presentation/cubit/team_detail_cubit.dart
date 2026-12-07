import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/team_detail/domain/entity/team_detail_item.dart';
import 'package:kickoff/app/feature/team_detail/domain/usecase/get_team_detail_usecase.dart';

part 'team_detail_state.dart';

class TeamDetailCubit extends Cubit<TeamDetailState> {
  final GetTeamDetailUseCase _getTeamDetailUseCase;

  TeamDetailCubit(this._getTeamDetailUseCase) : super(const TeamDetailInitial());

  Future<void> loadTeamDetail(String teamId) async {
    emit(const TeamDetailLoading());
    try {
      final teamDetail = await _getTeamDetailUseCase(teamId);
      emit(TeamDetailLoaded(teamDetail: teamDetail));
    } catch (e) { emit(TeamDetailError(e.toString())); }
  }

  void changeTab(int index) {
    if (state is TeamDetailLoaded) {
      final current = state as TeamDetailLoaded;
      emit(current.copyWith(selectedTabIndex: index));
    }
  }
}
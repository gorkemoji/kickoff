import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/league_detail/domain/entity/standing_item.dart';
import 'package:kickoff/app/feature/league_detail/domain/usecase/get_league_table_usecase.dart';

part 'league_detail_state.dart';

class LeagueDetailCubit extends Cubit<LeagueDetailState> {
  final GetLeagueTableUseCase _getLeagueTableUseCase;

  LeagueDetailCubit(this._getLeagueTableUseCase) : super(const LeagueDetailInitial());

  Future<void> loadLeagueDetail({required String compId, String? ccd, String? scd}) async {
    emit(const LeagueDetailLoading());
    try {
      final standings = await _getLeagueTableUseCase(compId: compId, ccd: ccd, scd: scd);
      emit(LeagueDetailLoaded(standings: standings));
    } catch (e) { emit(LeagueDetailError(e.toString())); }
  }

  void changeTab(int index) {
    if (state is LeagueDetailLoaded) {
      final current = state as LeagueDetailLoaded;
      emit(current.copyWith(selectedTabIndex: index));
    }
  }
}
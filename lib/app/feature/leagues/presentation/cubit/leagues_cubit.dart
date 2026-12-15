import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/leagues/domain/usecase/get_popular_leagues_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';

part 'leagues_state.dart';

class LeaguesCubit extends Cubit<LeaguesState> {
  final GetPopularLeaguesUseCase _getPopularLeaguesUseCase;

  LeaguesCubit(this._getPopularLeaguesUseCase) : super(const LeaguesInitial());

  Future<void> loadLeagues({bool forceRefresh = false}) async {
    if (state is! LeaguesLoaded) {
      emit(const LeaguesLoading());
    }

    try {
      final leagues = await _getPopularLeaguesUseCase(forceRefresh: forceRefresh);
      emit(LeaguesLoaded(leagues: leagues));
    } catch (e) {
      emit(LeaguesError(e.toString()));
    }
  }
}
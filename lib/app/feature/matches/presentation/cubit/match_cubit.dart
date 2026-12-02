import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_filter.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_live_matches_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_matches_date_usecase.dart';
import 'package:kickoff/core/extension/date_extension.dart';

part 'match_state.dart';

class MatchCubit extends Cubit<MatchState> {
  final GetMatchesByDateUseCase _getMatchesByDateUseCase;
  final GetLiveMatchesUseCase _getLiveMatchesUseCase;

  DateTime _currentDate = DateTime.now();
  MatchFilter _currentFilter = MatchFilter.all;

  MatchCubit(this._getMatchesByDateUseCase, this._getLiveMatchesUseCase) : super(const MatchInitial());

  Future<void> fetchMatches({DateTime? date, MatchFilter? filter}) async {
    if (date != null) _currentDate = date;
    if (filter != null) _currentFilter = filter;

    emit(const MatchLoading());
    await _loadData();
  }

  Future<void> refresh() async => await _loadData();

  Future<void> setFilter(MatchFilter filter) async {
    if (_currentFilter == filter && state is MatchLoaded) return;
    _currentFilter = filter;
    emit(const MatchLoading());
    await _loadData();
  }

  Future<void> _loadData() async {
    try {
      List<MatchGroup> groups;

      if (_currentFilter == MatchFilter.live) { groups = await _getLiveMatchesUseCase(); }
      else {
        final dateQuery = _currentDate.toApiDateString();
        groups = await _getMatchesByDateUseCase(dateQuery);
      }

      emit(MatchLoaded(groups: groups, selectedDate: _currentDate, filter: _currentFilter));
    } catch (e) { emit(MatchError(e.toString())); }
  }
}
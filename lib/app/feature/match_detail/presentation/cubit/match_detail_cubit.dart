import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/matches/domain/entity/h2h_match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/incident_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/lineup_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/statistic_item.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_incidents_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_lineups_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_live_matches_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_past_matches_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_statistics_usecase.dart';

part 'match_detail_state.dart';

class MatchDetailCubit extends Cubit<MatchDetailState> {
  final GetIncidentsUseCase _getIncidentsUseCase;
  final GetLineupsUseCase _getLineupsUseCase;
  final GetStatisticsUseCase _getStatisticsUseCase;
  final GetPastMatchesUseCase _getPastMatchesUseCase;
  final GetLiveMatchesUseCase _getLiveMatchesUseCase;

  MatchDetailCubit(this._getIncidentsUseCase, this._getLineupsUseCase, this._getStatisticsUseCase,
    this._getPastMatchesUseCase,
    this._getLiveMatchesUseCase,
  ) : super(const MatchDetailInitial());

  Future<void> loadMatchDetail(String matchId, {MatchItem? initialMatch}) async {
    emit(const MatchDetailLoading());
    try {
      MatchItem? currentMatch = initialMatch;

      if (currentMatch == null || currentMatch.homeTeam.name == 'Home') {
        try {
          final liveGroups = await _getLiveMatchesUseCase();
          for (final group in liveGroups) {
            for (final m in group.matches) {
              if (m.id == matchId) {
                currentMatch = m;
                break;
              }
            }
          }
        } catch (_) {}
      }

      final results = await Future.wait([
        _getIncidentsUseCase(matchId),
        _getLineupsUseCase(matchId),
        _getStatisticsUseCase(matchId),
        _getPastMatchesUseCase(matchId),
      ]);

      final incidents = results[0] as List<IncidentItem>;
      final lineups = results[1] as LineupItem;
      final statistics = results[2] as List<StatisticItem>;
      final pastMatches = results[3] as List<H2hMatchItem>;

      emit(MatchDetailLoaded(match: currentMatch, incidents: incidents,
        lineups: lineups, statistics: statistics, pastMatches: pastMatches,
      ));
    } catch (e) { emit(MatchDetailError(e.toString())); }
  }

  void changeTab(int tabIndex) {
    if (state is MatchDetailLoaded) {
      final current = state as MatchDetailLoaded;
      emit(current.copyWith(selectedTabIndex: tabIndex));
    }
  }
}
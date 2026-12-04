import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/matches/domain/entity/incident_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/lineup_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/statistic_item.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_incidents_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_lineups_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_statistics_usecase.dart';

part 'match_detail_state.dart';

class MatchDetailCubit extends Cubit<MatchDetailState> {
  final GetIncidentsUseCase _getIncidentsUseCase;
  final GetLineupsUseCase _getLineupsUseCase;
  final GetStatisticsUseCase _getStatisticsUseCase;

  MatchDetailCubit(this._getIncidentsUseCase, this._getLineupsUseCase, this._getStatisticsUseCase) : super(const MatchDetailInitial());

  Future<void> loadMatchDetail(String matchId) async {
    emit(const MatchDetailLoading());
    try {
      final results = await Future.wait([ // aynı anda yapmılır
        _getIncidentsUseCase(matchId),
        _getLineupsUseCase(matchId),
        _getStatisticsUseCase(matchId),
      ]);

      final incidents = results[0] as List<IncidentItem>;
      final lineups = results[1] as LineupItem;
      final statistics = results[2] as List<StatisticItem>;

      emit(MatchDetailLoaded(incidents: incidents, lineups: lineups, statistics: statistics));
    } catch (e) { emit(MatchDetailError(e.toString())); }
  }

  void changeTab(int tabIndex) {
    if (state is MatchDetailLoaded) {
      final current = state as MatchDetailLoaded;
      emit(current.copyWith(selectedTabIndex: tabIndex));
    }
  }
}
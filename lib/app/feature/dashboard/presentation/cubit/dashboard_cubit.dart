import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/dashboard/domain/entity/news_item.dart';
import 'package:kickoff/app/feature/dashboard/domain/usecase/get_latest_news_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_matches_date_usecase.dart';
import 'package:kickoff/core/extension/date_extension.dart';

part 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final GetMatchesByDateUseCase _getMatchesByDateUseCase;
  final GetLatestNewsUseCase _getLatestNewsUseCase;

  DashboardCubit(this._getMatchesByDateUseCase, this._getLatestNewsUseCase) : super(const DashboardInitial());

  Future<void> loadDashboard() async {
    emit(const DashboardLoading());
    try {
      final todayStr = DateTime.now().toApiDateString();
      final results = await Future.wait([_getMatchesByDateUseCase(todayStr), _getLatestNewsUseCase()]);

      final groups = results[0] as List<MatchGroup>;
      final newsList = results[1] as List<NewsItem>;

      emit(DashboardLoaded(leagueGroups: groups, newsList: newsList));
    } catch (e) { emit(DashboardError(e.toString())); }
  }

  void selectLeague(int index) {
    if (state is DashboardLoaded) {
      final current = state as DashboardLoaded;
      emit(current.copyWith(selectedLeagueIndex: index));
    }
  }
}
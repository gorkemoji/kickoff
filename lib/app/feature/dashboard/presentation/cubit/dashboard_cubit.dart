import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/dashboard/domain/entity/news_item.dart';
import 'package:kickoff/app/feature/dashboard/domain/usecase/get_latest_news_usecase.dart';
import 'package:kickoff/app/feature/leagues/domain/usecase/get_popular_leagues_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_matches_date_usecase.dart';
import 'package:kickoff/core/extension/date_extension.dart';

part 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final GetMatchesByDateUseCase _getMatchesByDateUseCase;
  final GetLatestNewsUseCase _getLatestNewsUseCase;
  final GetPopularLeaguesUseCase _getPopularLeaguesUseCase;

  DashboardCubit(
    this._getMatchesByDateUseCase,
    this._getLatestNewsUseCase,
    this._getPopularLeaguesUseCase,
  ) : super(const DashboardInitial());

  Future<void> loadDashboard() async {
    emit(const DashboardLoading());
    try {
      final todayStr = DateTime.now().toApiDateString();
      final results = await Future.wait([
        _getMatchesByDateUseCase(todayStr),
        _getLatestNewsUseCase(),
        _getPopularLeaguesUseCase(),
      ]);

      final todayGroups = results[0] as List<MatchGroup>;
      final newsList = results[1] as List<NewsItem>;
      final popularGroups = results[2] as List<MatchGroup>;

      final Map<String, List<MatchItem>> todayMatchesMap = {};
      for (final group in todayGroups) {
        todayMatchesMap[group.stageId] = group.matches;
      }

      final List<MatchGroup> mergedPopularGroups = [];

      for (final popGroup in popularGroups) {
        List<MatchItem> matches = todayMatchesMap[popGroup.stageId] ?? [];

        if (matches.isEmpty) {
          final matchedTodayGroup = todayGroups.firstWhere(
            (g) => g.leagueName.toLowerCase().contains(popGroup.leagueName.toLowerCase()) ||
                popGroup.leagueName.toLowerCase().contains(g.leagueName.toLowerCase()),
            orElse: () => const MatchGroup(
              stageId: '',
              leagueName: '',
              country: '',
              countryCode: '',
              stageCode: '',
              matches: [],
            ),
          );
          matches = matchedTodayGroup.matches;
        }

        mergedPopularGroups.add(MatchGroup(
          stageId: popGroup.stageId,
          leagueName: popGroup.leagueName,
          country: popGroup.country,
          countryCode: popGroup.countryCode,
          stageCode: popGroup.stageCode,
          badgeUrl: popGroup.badgeUrl,
          matches: matches,
        ));
      }

      final displayGroups = (mergedPopularGroups.isNotEmpty) ? mergedPopularGroups : todayGroups;

      emit(DashboardLoaded(leagueGroups: displayGroups, newsList: newsList));
    } catch (e) {
      emit(DashboardError(e.toString()));
    }
  }

  void selectLeague(int index) {
    if (state is DashboardLoaded) {
      final current = state as DashboardLoaded;
      emit(current.copyWith(selectedLeagueIndex: index));
    }
  }
}

import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/service/demo_match_simulator.dart';
import 'package:kickoff/app/common/service/live_activity_service.dart';
import 'package:kickoff/app/feature/matches/domain/entity/h2h_match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/incident_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/lineup_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/feature/matches/domain/entity/statistic_item.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_incidents_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_lineups_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_live_matches_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_matches_date_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_past_matches_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_statistics_usecase.dart';
import 'package:kickoff/core/extension/date_extension.dart';
import 'package:kickoff/core/service/favorite_service.dart';
import 'package:kickoff/core/service/notification_service.dart';
import 'package:kickoff/core/util/incident_formatter_util.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:material_ui/material_ui.dart';

part 'match_detail_state.dart';

class MatchDetailCubit extends Cubit<MatchDetailState> {
  final GetIncidentsUseCase _getIncidentsUseCase;
  final GetLineupsUseCase _getLineupsUseCase;
  final GetStatisticsUseCase _getStatisticsUseCase;
  final GetPastMatchesUseCase _getPastMatchesUseCase;
  final GetLiveMatchesUseCase _getLiveMatchesUseCase;
  final GetMatchesByDateUseCase _getMatchesByDateUseCase;
  final LiveActivityService _liveActivityService;
  final NotificationService _notificationService;
  final DemoMatchSimulator _demoMatchSimulator;
  final FavoriteService _favoriteService;

  Timer? _liveMatchTimer;

  MatchDetailCubit(
    this._getIncidentsUseCase,
    this._getLineupsUseCase,
    this._getStatisticsUseCase,
    this._getPastMatchesUseCase,
    this._getLiveMatchesUseCase,
    this._getMatchesByDateUseCase,
    this._liveActivityService,
    this._notificationService,
    this._demoMatchSimulator,
    this._favoriteService,
  ) : super(const MatchDetailInitial());

  Future<void> loadMatchDetail(String matchId, {MatchItem? initialMatch}) async {
    _stopLiveMatchTimer();
    emit(const MatchDetailLoading());
    try {
      MatchItem? currentMatch = initialMatch;

      if (currentMatch == null || currentMatch.homeTeam.name == 'Home' || currentMatch.homeTeam.name.isEmpty) {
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

          if (currentMatch == null ||
              currentMatch.homeTeam.name == 'Home' ||
              currentMatch.homeTeam.name == 'Takım') {
            final todayStr = DateTime.now().toApiDateString();
            final dateGroups = await _getMatchesByDateUseCase(todayStr);
            for (final group in dateGroups) {
              for (final m in group.matches) {
                if (m.id == matchId) {
                  currentMatch = m;
                  break;
                }
              }
            }
          }
        } catch (_) {}
      }

      final isLive = currentMatch?.isLive ?? false;

      final results = await Future.wait([
        _getIncidentsUseCase(matchId, isLive: isLive),
        _getLineupsUseCase(matchId, isLive: isLive),
        _getStatisticsUseCase(matchId, isLive: isLive),
        _getPastMatchesUseCase(matchId),
      ]);

      final incidents = results[0] as List<IncidentItem>;
      final lineups = results[1] as LineupItem;
      final statistics = results[2] as List<StatisticItem>;
      final pastMatches = results[3] as List<H2hMatchItem>;

      final isFav = await _favoriteService.isMatchFavorite(matchId);

      emit(MatchDetailLoaded(
        match: currentMatch,
        incidents: incidents,
        lineups: lineups,
        statistics: statistics,
        pastMatches: pastMatches,
        isFavorite: isFav,
      ));

      if (isLive) {
        _startLiveMatchTimer(matchId);
      }
    } catch (e) {
      emit(MatchDetailError(e.toString()));
    }
  }

  void _startLiveMatchTimer(String matchId) {
    _stopLiveMatchTimer();
    _liveMatchTimer = Timer.periodic(const Duration(seconds: 60), (_) async {
      if (state is! MatchDetailLoaded) return;
      try {
        MatchItem? updatedLiveMatch;
        try {
          final liveGroups = await _getLiveMatchesUseCase();
          for (final group in liveGroups) {
            for (final m in group.matches) {
              if (m.id == matchId) {
                updatedLiveMatch = m;
                break;
              }
            }
          }
        } catch (_) {}

        final results = await Future.wait([
          _getIncidentsUseCase(matchId, isLive: true),
          _getLineupsUseCase(matchId, isLive: true),
          _getStatisticsUseCase(matchId, isLive: true),
        ]);

        if (state is MatchDetailLoaded) {
          final current = state as MatchDetailLoaded;
          final incidents = results[0] as List<IncidentItem>;

          emit(current.copyWith(
            match: updatedLiveMatch ?? current.match,
            incidents: incidents,
            lineups: results[1] as LineupItem,
            statistics: results[2] as List<StatisticItem>,
          ));

          if (updatedLiveMatch != null && NavigatorUtil.context != null && NavigatorUtil.context!.mounted) {
            final lastEvent = incidents.isNotEmpty
                ? IncidentFormatterUtil.formatIncident(NavigatorUtil.context!, incidents.last)
                : null;
            await _liveActivityService.updateMatchActivity(
              updatedLiveMatch,
              leagueName: updatedLiveMatch.leagueName,
              lastEvent: lastEvent,
            );
          }
        }
      } catch (e) {
        debugPrint('Live match detail periodic update error: $e');
      }
    });
  }

  void _stopLiveMatchTimer() {
    _liveMatchTimer?.cancel();
    _liveMatchTimer = null;
  }

  Future<bool> toggleFavorite(MatchItem match) async {
    final newFavStatus = await _favoriteService.toggleFavoriteMatch(match);

    if (state is MatchDetailLoaded) {
      final current = state as MatchDetailLoaded;
      emit(current.copyWith(isFavorite: newFavStatus));
    }
    return newFavStatus;
  }

  Future<bool> startLiveActivity(BuildContext context, MatchItem match, {String leagueName = 'LEAGUE'}) async {
    List<IncidentItem> incidentsList = [];
    if (state is MatchDetailLoaded) {
      incidentsList = (state as MatchDetailLoaded).incidents;
    }

    if (match.status == MatchStatus.finished) {
      final initialDemoMatch = MatchItem(
        id: match.id,
        homeTeam: match.homeTeam,
        awayTeam: match.awayTeam,
        leagueName: leagueName,
        roundInfo: match.roundInfo,
        homeScore: 0,
        awayScore: 0,
        status: MatchStatus.live,
        statusDescription: "1'",
        startTime: DateTime.now(),
      );

      final initialEvent = IncidentFormatterUtil.matchStarted(context);

      final success = await _liveActivityService.startMatchActivity(
        initialDemoMatch,
        leagueName: leagueName,
        lastEvent: initialEvent,
      );

      if (!context.mounted) return success;

      _demoMatchSimulator.startSimulation(
        context: context,
        baseMatch: match,
        leagueName: leagueName,
        incidents: incidentsList,
        onUpdate: (simulatedMatch, eventText) {
          if (state is MatchDetailLoaded) {
            final current = state as MatchDetailLoaded;
            emit(current.copyWith(match: simulatedMatch));
          }
        },
        onComplete: () {
          debugPrint('Dynamic match simulation complete.');
        },
      );

      return success;
    }

    final lastEvent = incidentsList.isNotEmpty
        ? IncidentFormatterUtil.formatIncident(context, incidentsList.last)
        : null;

    final success = await _liveActivityService.startMatchActivity(
      match,
      leagueName: leagueName,
      lastEvent: lastEvent,
    );

    return success;
  }

  Future<bool> enableMatchNotification(MatchItem match) async {
    final granted = await _notificationService.requestPermission();
    return granted;
  }

  Future<void> sendTestNotification(MatchItem match) async {
    final id = match.id.hashCode;
    await _notificationService.scheduleMatchStartNotification(
      id: id,
      matchId: match.id,
      homeTeamName: match.homeTeam.name,
      awayTeamName: match.awayTeam.name,
      homeLogo: match.homeTeam.logoPath,
      awayLogo: match.awayTeam.logoPath,
      matchStartTime: match.startTime ?? DateTime.now(),
    );
  }

  void changeTab(int tabIndex) {
    if (state is MatchDetailLoaded) {
      final current = state as MatchDetailLoaded;
      emit(current.copyWith(selectedTabIndex: tabIndex));
    }
  }

  @override
  Future<void> close() {
    _stopLiveMatchTimer();
    _demoMatchSimulator.stopSimulation();
    return super.close();
  }
}

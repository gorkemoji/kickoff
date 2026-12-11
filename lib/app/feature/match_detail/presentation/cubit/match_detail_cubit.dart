import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/feature/matches/domain/entity/h2h_match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/incident_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/incident_type.dart';
import 'package:kickoff/app/feature/matches/domain/entity/lineup_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/statistic_item.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_incidents_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_lineups_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_live_matches_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_matches_date_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_past_matches_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_statistics_usecase.dart';
import 'package:kickoff/core/extension/date_extension.dart';
import 'package:kickoff/core/service/live_activity_service.dart';
import 'package:kickoff/core/service/notification_service.dart';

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

  MatchDetailCubit(
    this._getIncidentsUseCase,
    this._getLineupsUseCase,
    this._getStatisticsUseCase,
    this._getPastMatchesUseCase,
    this._getLiveMatchesUseCase,
    this._getMatchesByDateUseCase,
    this._liveActivityService,
    this._notificationService,
  ) : super(const MatchDetailInitial());

  Future<void> loadMatchDetail(String matchId, {MatchItem? initialMatch}) async {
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

          // 2. Canlıda yoksa günün maçlarında ara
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
    } catch (e) {
      emit(MatchDetailError(e.toString()));
    }
  }

  Future<bool> startLiveActivity(MatchItem match, {String leagueName = 'LEAGUE'}) async {
    String? lastEventText;
    if (state is MatchDetailLoaded) {
      final loadedState = state as MatchDetailLoaded;
      if (loadedState.incidents.isNotEmpty) {
        final lastIncident = loadedState.incidents.last;
        final min = "${lastIncident.minute}'";
        switch (lastIncident.type) {
          case IncidentType.goal:
            final scoreText = lastIncident.score != null ? ' (${lastIncident.score})' : '';
            lastEventText = "$min Goal: ${lastIncident.playerName}$scoreText";
          case IncidentType.yellowCard: lastEventText = "$min Yellow Card: ${lastIncident.playerName}";
          case IncidentType.redCard: lastEventText = "$min Red Card: ${lastIncident.playerName}";
          case IncidentType.substitution: lastEventText = "$min Substitution: ${lastIncident.playerName}";
          default: lastEventText = "$min Event: ${lastIncident.playerName}";
        }
      }
    }

    return await _liveActivityService.startMatchActivity(match, leagueName: leagueName,
      lastEvent: lastEventText,
    );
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
}
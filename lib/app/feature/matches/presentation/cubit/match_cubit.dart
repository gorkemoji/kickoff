import 'dart:async';
import 'dart:io';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_config.dart';
import 'package:kickoff/app/common/service/live_activity_service.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_filter.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_live_matches_usecase.dart';
import 'package:kickoff/app/feature/matches/domain/usecase/get_matches_date_usecase.dart';
import 'package:kickoff/core/extension/date_extension.dart';

part 'match_state.dart';

class MatchCubit extends Cubit<MatchState> {
  final GetMatchesByDateUseCase _getMatchesByDateUseCase;
  final GetLiveMatchesUseCase _getLiveMatchesUseCase;
  final LiveActivityService _liveActivityService;

  late final AppLifecycleListener _lifecycleListener;
  DateTime _currentDate = DateTime.now();
  MatchFilter _currentFilter = MatchFilter.all;
  Timer? _liveRefreshTimer;
  bool _isFetching = false;

  MatchCubit(
    this._getMatchesByDateUseCase,
    this._getLiveMatchesUseCase,
    this._liveActivityService,
  ) : super(const MatchInitial()) {
    _lifecycleListener = AppLifecycleListener(
      onPause: pauseLiveTimer,
      onResume: resumeLiveTimer,
    );
  }

  Future<void> fetchMatches({DateTime? date, MatchFilter? filter, bool forceRefresh = false}) async {
    if (date != null) _currentDate = date;
    if (filter != null) _currentFilter = filter;

    _stopLiveTimer();
    emit(const MatchLoading());
    await _loadData(forceRefresh: forceRefresh);
  }

  Future<void> refresh() async {
    if (_isFetching) return;
    await _loadData(isSilentRefresh: true, forceRefresh: true);
  }

  Future<void> setFilter(MatchFilter filter) async {
    if (_currentFilter == filter && state is MatchLoaded) return;
    _currentFilter = filter;
    _stopLiveTimer();
    emit(const MatchLoading());
    await _loadData();
  }

  Future<void> _loadData({bool isSilentRefresh = false, bool forceRefresh = false}) async {
    if (_isFetching) return;
    _isFetching = true;

    try {
      List<MatchGroup> groups;

      if (_currentFilter == MatchFilter.live) {
        groups = await _getLiveMatchesUseCase();
      } else if (_currentFilter == MatchFilter.finished) {
        final dateQuery = _currentDate.toApiDateString();
        final rawGroups = await _getMatchesByDateUseCase(dateQuery, forceRefresh: forceRefresh);
        groups = rawGroups
            .map(
              (g) => MatchGroup(
                stageId: g.stageId,
                leagueName: g.leagueName,
                country: g.country,
                countryCode: g.countryCode,
                stageCode: g.stageCode,
                badgeUrl: g.badgeUrl,
                matches: g.matches.where((m) => m.status == MatchStatus.finished).toList(),
              ),
            )
            .where((g) => g.matches.isNotEmpty)
            .toList();
      } else {
        final dateQuery = _currentDate.toApiDateString();
        groups = await _getMatchesByDateUseCase(dateQuery, forceRefresh: forceRefresh);

        if (_currentDate.isToday) {
          try {
            final liveGroups = await _getLiveMatchesUseCase();
            groups = _mergeAllAndLiveGroups(groups, liveGroups);
          } catch (e) {
            debugPrint('Live matches merge fallback: $e');
          }
        }
      }

      emit(MatchLoaded(groups: groups, selectedDate: _currentDate, filter: _currentFilter));

      await _updateActiveLiveActivities(groups);

      _checkAndStartLiveTimer(groups);
    } catch (e) {
      if (state is MatchLoaded && isSilentRefresh) {
        final current = state as MatchLoaded;
        emit(MatchLoaded(
          groups: current.groups,
          selectedDate: current.selectedDate,
          filter: current.filter,
          errorMessage: 'Could not update matches. Showing cached data.',
        ));
      } else {
        emit(MatchError(e.toString()));
      }
    } finally {
      _isFetching = false;
    }
  }

  Future<void> _updateActiveLiveActivities(List<MatchGroup> groups) async {
    if (!Platform.isIOS) return;

    try {
      final activeIds = await _liveActivityService.getAllActivitiesIds();
      if (activeIds.isEmpty) return;

      for (final group in groups) {
        for (final match in group.matches) {
          if (activeIds.contains(match.id)) {
            if (match.status == MatchStatus.finished) {
              await _liveActivityService.endMatchActivity(match.id);
            } else {
              await _liveActivityService.updateMatchActivity(match, leagueName: group.leagueName);
            }
          }
        }
      }
    } catch (e) {
      debugPrint('Live activity foreground update error: $e');
    }
  }

  List<MatchGroup> _mergeAllAndLiveGroups(List<MatchGroup> dateGroups, List<MatchGroup> liveGroups) {
    if (liveGroups.isEmpty) return dateGroups;

    final combinedGroupsMap = <String, MatchGroup>{};

    for (final group in dateGroups) {
      combinedGroupsMap[group.stageId] = group;
    }

    for (final liveGroup in liveGroups) {
      if (combinedGroupsMap.containsKey(liveGroup.stageId)) {
        final existingGroup = combinedGroupsMap[liveGroup.stageId]!;
        final matchMap = <String, MatchItem>{
          for (final m in existingGroup.matches) m.id: m,
        };
        for (final m in liveGroup.matches) {
          matchMap[m.id] = m;
        }
        combinedGroupsMap[liveGroup.stageId] = MatchGroup(
          stageId: existingGroup.stageId,
          leagueName: existingGroup.leagueName,
          country: existingGroup.country,
          countryCode: existingGroup.countryCode,
          stageCode: existingGroup.stageCode,
          badgeUrl: existingGroup.badgeUrl,
          matches: matchMap.values.toList(),
        );
      } else {
        combinedGroupsMap[liveGroup.stageId] = liveGroup;
      }
    }

    final allCombinedGroups = combinedGroupsMap.values.toList();

    if (!_currentDate.isToday) return allCombinedGroups;

    final liveMatches = <MatchItem>[];
    final liveMatchIds = <String>{};

    for (final group in allCombinedGroups) {
      for (final m in group.matches) {
        if (m.isLive && !liveMatchIds.contains(m.id)) {
          liveMatches.add(m);
          liveMatchIds.add(m.id);
        }
      }
    }

    if (liveMatches.isEmpty) return allCombinedGroups;

    final liveNowGroup = MatchGroup(
      stageId: 'live_now_section',
      leagueName: 'LIVE NOW',
      country: 'LIVE',
      countryCode: 'live',
      stageCode: 'live-now',
      matches: liveMatches,
    );

    final filteredLeagueGroups = allCombinedGroups
        .map(
          (g) => MatchGroup(
            stageId: g.stageId,
            leagueName: g.leagueName,
            country: g.country,
            countryCode: g.countryCode,
            stageCode: g.stageCode,
            badgeUrl: g.badgeUrl,
            matches: g.matches.where((m) => !liveMatchIds.contains(m.id)).toList(),
          ),
        )
        .where((g) => g.matches.isNotEmpty)
        .toList();

    return [liveNowGroup, ...filteredLeagueGroups];
  }

  void _checkAndStartLiveTimer(List<MatchGroup> groups) {
    final hasLiveMatches = groups.any((g) => g.matches.any((m) => m.isLive));

    if (hasLiveMatches || _currentFilter == MatchFilter.live) {
      _startLiveTimer();
    } else {
      _stopLiveTimer();
    }
  }

  void _startLiveTimer() {
    _stopLiveTimer();
    _liveRefreshTimer = Timer.periodic(AppConfig.liveRefreshInterval, (_) {
      refresh();
    });
  }

  void pauseLiveTimer() => _stopLiveTimer();

  void resumeLiveTimer() {
    if (state is MatchLoaded) {
      final currentGroups = (state as MatchLoaded).groups;
      _checkAndStartLiveTimer(currentGroups);
    }
  }

  void _stopLiveTimer() {
    _liveRefreshTimer?.cancel();
    _liveRefreshTimer = null;
  }

  @override
  Future<void> close() {
    _lifecycleListener.dispose();
    _stopLiveTimer();
    return super.close();
  }
}

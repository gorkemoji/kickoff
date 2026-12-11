import 'dart:io';
import 'package:kickoff/app/feature/match_detail/presentation/view/match_detail_view.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:live_activities/live_activities.dart';
import 'package:live_activities/models/live_activity_file.dart';
import 'package:material_ui/material_ui.dart';

class LiveActivityService {
  final LiveActivities _liveActivities = LiveActivities();
  static const String _appGroupId = 'group.com.gorkemoji.kickoff';

  bool _initialized = false;

  Future<void> init() async {
    if (!Platform.isIOS) return;
    if (_initialized) return;

    try {
      await _liveActivities.init(appGroupId: _appGroupId, urlScheme: 'kickoff');
      _initialized = true;
    } catch (e) {
      debugPrint('Live Activity service init error: $e');
    }
  }

  Future<bool> areActivitiesEnabled() async {
    if (!Platform.isIOS) return false;
    try {
      await init();
      return await _liveActivities.areActivitiesEnabled();
    } catch (e) { return false; }
  }

  Future<void> cleanOrphanActivities(List<String> validLiveMatchIds) async {
    if (!Platform.isIOS) return;

    try {
      final activeIds = await getAllActivitiesIds();
      for (final id in activeIds) {
        if (!validLiveMatchIds.contains(id)) await endMatchActivity(id);
      }
    } catch (e) { debugPrint('Orphan activities clean error: $e'); }
  }

  Future<List<String>> getAllActivitiesIds() async {
    if (!Platform.isIOS) return [];
    try {
      await init();
      return await _liveActivities.getAllActivitiesIds();
    } catch (e) {
      return [];
    }
  }

  /// Canlı dakikaya göre sayacın başlangıç zamanını (periodStartedAt) hesaplar
  DateTime _calculatePeriodStartedAt(MatchItem match) {
    final now = DateTime.now().toUtc();
    final rawStatus = match.statusDescription.replaceAll(RegExp(r'[^0-9]'), '');
    final currentMin = int.tryParse(rawStatus);

    if (currentMin != null && currentMin > 0 && currentMin <= 120) {
      return now.subtract(Duration(minutes: currentMin));
    }

    if (match.statusDescription.toUpperCase() == 'HT') {
      return now.subtract(const Duration(minutes: 45));
    }

    return match.startTime?.toUtc() ?? now;
  }

  void listenToDeepLinks(BuildContext Function() getContext) {
    if (!Platform.isIOS) return;

    _liveActivities.urlSchemeStream().listen((data) async {
      final url = data.url;
      debugPrint('Live Activity tapped: $url');
      if (url == null || url.isEmpty) return;

      try {
        final uri = Uri.parse(url);
        final matchId = uri.queryParameters['matchId'] ?? uri.queryParameters['id'];
        if (matchId == null || matchId.isEmpty) return;

        final context = getContext();
        if (!context.mounted) return;

        final targetMatch = MatchItem(id: matchId, status: MatchStatus.live,
          statusDescription: 'LIVE',
          homeTeam: const MatchTeam(id: '', name: 'Home'),
          awayTeam: const MatchTeam(id: '', name: 'Away'),
        );

        NavigatorUtil.push(context, MatchDetailView(match: targetMatch));
      } catch (e) { debugPrint('Deep link error: $e'); }
    });
  }

  Future<bool> startMatchActivity(
    MatchItem match, {
    String? leagueName,
    String? lastEvent,
  }) async {
    if (!Platform.isIOS) return false;

    try {
      await init();

      final enabled = await areActivitiesEnabled();
      if (!enabled) {
        debugPrint('Live Activities permissions are disabled by user.');
      }

      final String candidateLeague = (leagueName != null && leagueName.isNotEmpty) ? leagueName : (match.leagueName ?? '');
      final String upperLeague = candidateLeague.toUpperCase().trim();

      final String validLeagueName = (upperLeague.isNotEmpty &&
              upperLeague != 'LEAGUE' &&
              upperLeague != 'LIVE NOW' &&
              upperLeague != 'LIVE')
          ? candidateLeague
          : (match.leagueName != null && match.leagueName!.isNotEmpty
              ? match.leagueName!
              : 'LEAGUE');

      final homeAbbr = match.homeTeam.abbreviation ??
          (match.homeTeam.name.length >= 3 ? match.homeTeam.name.substring(0, 3).toUpperCase() : match.homeTeam.name.toUpperCase());
      final awayAbbr = match.awayTeam.abbreviation ??
          (match.awayTeam.name.length >= 3 ? match.awayTeam.name.substring(0, 3).toUpperCase() : match.awayTeam.name.toUpperCase());

      final String eventText = (lastEvent != null && lastEvent.isNotEmpty)
          ? lastEvent
          : '${match.homeScore ?? 0} - ${match.awayScore ?? 0} LIVE TRACKING';

      final periodStartedAt = _calculatePeriodStartedAt(match);

      debugPrint(match.homeTeam.logoPath);

      final Map<String, dynamic> activityData = {
        'matchId': match.id,
        'leagueName': validLeagueName,
        'homeName': match.homeTeam.name,
        'awayName': match.awayTeam.name,
        'homeAbbr': homeAbbr,
        'awayAbbr': awayAbbr,
        if (match.homeTeam.logoPath != null && match.homeTeam.logoPath!.isNotEmpty)
          'homeLogo': LiveActivityFileFromUrl.image(
            'https://lsm-static-prod.livescore.com/medium/${match.homeTeam.logoPath}',
            imageOptions: LiveActivityImageFileOptions(resizeFactor: 0.3),
          ),
        if (match.awayTeam.logoPath != null && match.awayTeam.logoPath!.isNotEmpty)
          'awayLogo': LiveActivityFileFromUrl.image(
            'https://lsm-static-prod.livescore.com/medium/${match.awayTeam.logoPath}',
            imageOptions: LiveActivityImageFileOptions(resizeFactor: 0.3),
          ),
        'homeScore': '${match.homeScore ?? 0}',
        'awayScore': '${match.awayScore ?? 0}',
        'statusLabel': match.statusDescription.isNotEmpty ? match.statusDescription : 'LIVE',
        'phase': match.statusDescription,
        'periodStartedAt': periodStartedAt.toIso8601String(),
        'lastEvent': eventText,
      };

      final activeActivities = await _liveActivities.getAllActivitiesIds();
      if (activeActivities.contains(match.id)) {
        await updateMatchActivity(match, leagueName: validLeagueName, lastEvent: lastEvent);
        return true;
      }

      await _liveActivities.createActivity(match.id, activityData, removeWhenAppIsKilled: false);

      debugPrint('Live Activity started for match: ${match.id}');
      return true;
    } catch (e) {
      debugPrint('Live Activity Service start error: $e');
      return false;
    }
  }

  Future<void> updateMatchActivity(
    MatchItem match, {
    String? leagueName,
    String? lastEvent,
  }) async {
    if (!Platform.isIOS) return;

    try {
      final String candidateLeague = (leagueName != null && leagueName.isNotEmpty) ? leagueName : (match.leagueName ?? '');
      final String upperLeague = candidateLeague.toUpperCase().trim();

      final String validLeagueName = (upperLeague.isNotEmpty &&
              upperLeague != 'LEAGUE' &&
              upperLeague != 'LIVE NOW' &&
              upperLeague != 'LIVE')
          ? candidateLeague
          : (match.leagueName != null && match.leagueName!.isNotEmpty
              ? match.leagueName!
              : 'LEAGUE');

      final homeAbbr = match.homeTeam.abbreviation ??
          (match.homeTeam.name.length >= 3 ? match.homeTeam.name.substring(0, 3).toUpperCase() : match.homeTeam.name.toUpperCase());
      final awayAbbr = match.awayTeam.abbreviation ??
          (match.awayTeam.name.length >= 3 ? match.awayTeam.name.substring(0, 3).toUpperCase() : match.awayTeam.name.toUpperCase());

      final String eventText = (lastEvent != null && lastEvent.isNotEmpty)
          ? lastEvent
          : 'SCORE: ${match.homeScore ?? 0} - ${match.awayScore ?? 0}';

      final periodStartedAt = _calculatePeriodStartedAt(match);

      final Map<String, dynamic> activityData = {
        'matchId': match.id,
        'leagueName': validLeagueName,
        'homeName': match.homeTeam.name,
        'awayName': match.awayTeam.name,
        'homeAbbr': homeAbbr,
        'awayAbbr': awayAbbr,
        'homeScore': '${match.homeScore ?? 0}',
        'awayScore': '${match.awayScore ?? 0}',
        'statusLabel': match.statusDescription,
        'phase': match.statusDescription,
        'periodStartedAt': periodStartedAt.toIso8601String(),
        'lastEvent': eventText,
      };

      await _liveActivities.updateActivity(match.id, activityData);
      debugPrint('Live Activity updated for match: ${match.id}');

      if (match.status == MatchStatus.finished) {
        await endMatchActivity(match.id);
      }
    } catch (e) { debugPrint('Live Activity Service update error: $e'); }
  }

  Future<void> endMatchActivity(String matchId) async {
    if (!Platform.isIOS) return;

    try {
      await _liveActivities.endActivity(matchId);
      debugPrint('Live Activity ended for match: $matchId');
    } catch (e) { debugPrint('LiveActivityService end error: $e'); }
  }

  Future<void> endAllActivities() async {
    if (!Platform.isIOS) return;

    try {
      await _liveActivities.endAllActivities();
      debugPrint('All live activities ended.');
    } catch (e) { debugPrint('Live Activity Service end all error: $e'); }
  }
}
import 'dart:io';
import 'package:kickoff/app/common/constant/app_urls.dart';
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
  final Map<String, String> _activityIdMap = {};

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
    } catch (e) {
      return false;
    }
  }

  Future<void> cleanOrphanActivities(List<String> validLiveMatchIds) async {
    if (!Platform.isIOS) return;

    try {
      final activeIds = await getAllActivitiesIds();
      for (final id in activeIds) {
        if (!validLiveMatchIds.contains(id)) await endMatchActivity(id);
      }
    } catch (e) {
      debugPrint('Orphan activities clean error: $e');
    }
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

        final targetMatch = MatchItem(
          id: matchId,
          status: MatchStatus.live,
          statusDescription: 'LIVE',
          homeTeam: const MatchTeam(id: '', name: 'Home'),
          awayTeam: const MatchTeam(id: '', name: 'Away'),
        );

        NavigatorUtil.push(context, MatchDetailView(match: targetMatch));
      } catch (e) {
        debugPrint('Deep link error: $e');
      }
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

      final homeAbbr = match.homeTeam.abbreviation ??
          (match.homeTeam.name.length >= 3 ? match.homeTeam.name.substring(0, 3).toUpperCase() : match.homeTeam.name.toUpperCase());
      final awayAbbr = match.awayTeam.abbreviation ??
          (match.awayTeam.name.length >= 3 ? match.awayTeam.name.substring(0, 3).toUpperCase() : match.awayTeam.name.toUpperCase());

      final String eventText = lastEvent ?? '';
      final periodStartedAt = _calculatePeriodStartedAt(match);

      final Map<String, dynamic> activityData = {
        'matchId': match.id,
        'leagueName': 'KICKOFF',
        'homeName': match.homeTeam.name,
        'awayName': match.awayTeam.name,
        'homeAbbr': homeAbbr,
        'awayAbbr': awayAbbr,
        'homeColor': match.homeTeam.firstColor ?? '94D62A',
        'awayColor': match.awayTeam.firstColor ?? '94D62A',
        'homeScore': '${match.homeScore ?? 0}',
        'awayScore': '${match.awayScore ?? 0}',
        'statusLabel': match.statusDescription.isNotEmpty ? match.statusDescription : 'LIVE',
        'phase': match.statusDescription,
        'periodStartedAt': periodStartedAt.toIso8601String(),
        'lastEvent': eventText,
      };

      if (match.homeTeam.logoPath != null &&
          match.homeTeam.logoPath!.trim().isNotEmpty &&
          !match.homeTeam.logoPath!.contains('unknown')) {
        final logoUrl = AppUrls.teamLogoHigh(match.homeTeam.logoPath);
        if (logoUrl.isNotEmpty) {
          activityData['homeLogo'] = LiveActivityFileFromUrl(logoUrl);
        }
      }

      if (match.awayTeam.logoPath != null &&
          match.awayTeam.logoPath!.trim().isNotEmpty &&
          !match.awayTeam.logoPath!.contains('unknown')) {
        final logoUrl = AppUrls.teamLogoHigh(match.awayTeam.logoPath);
        if (logoUrl.isNotEmpty) {
          activityData['awayLogo'] = LiveActivityFileFromUrl(logoUrl);
        }
      }

      final activeActivities = await _liveActivities.getAllActivitiesIds();
      if (activeActivities.contains(match.id) || _activityIdMap.containsKey(match.id)) {
        await updateMatchActivity(match, leagueName: 'KICKOFF', lastEvent: lastEvent);
        return true;
      }

      String? createdActivityId;
      try {
        createdActivityId = await _liveActivities.createActivity(
          match.id,
          activityData,
          removeWhenAppIsKilled: false,
          staleIn: const Duration(minutes: 15),
        );
      } catch (e) {
        debugPrint('Live Activity create error ($e), retrying without logo URLs...');
        activityData.remove('homeLogo');
        activityData.remove('awayLogo');

        createdActivityId = await _liveActivities.createActivity(
          match.id,
          activityData,
          removeWhenAppIsKilled: false,
          staleIn: const Duration(minutes: 15),
        );
      }

      if (createdActivityId != null && createdActivityId.isNotEmpty) {
        _activityIdMap[match.id] = createdActivityId;
      }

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
      final homeAbbr = match.homeTeam.abbreviation ??
          (match.homeTeam.name.length >= 3 ? match.homeTeam.name.substring(0, 3).toUpperCase() : match.homeTeam.name.toUpperCase());
      final awayAbbr = match.awayTeam.abbreviation ??
          (match.awayTeam.name.length >= 3 ? match.awayTeam.name.substring(0, 3).toUpperCase() : match.awayTeam.name.toUpperCase());

      final String eventText = lastEvent ?? '';
      final periodStartedAt = _calculatePeriodStartedAt(match);

      final Map<String, dynamic> activityData = {
        'matchId': match.id,
        'leagueName': 'KICKOFF',
        'homeName': match.homeTeam.name,
        'awayName': match.awayTeam.name,
        'homeAbbr': homeAbbr,
        'awayAbbr': awayAbbr,
        'homeColor': match.homeTeam.firstColor ?? '94D62A',
        'awayColor': match.awayTeam.firstColor ?? '94D62A',
        'homeScore': '${match.homeScore ?? 0}',
        'awayScore': '${match.awayScore ?? 0}',
        'statusLabel': match.statusDescription,
        'phase': match.statusDescription,
        'periodStartedAt': periodStartedAt.toIso8601String(),
        'lastEvent': eventText,
      };

      if (match.homeTeam.logoPath != null &&
          match.homeTeam.logoPath!.trim().isNotEmpty &&
          !match.homeTeam.logoPath!.contains('unknown')) {
        final logoUrl = AppUrls.teamLogoHigh(match.homeTeam.logoPath);
        if (logoUrl.isNotEmpty) {
          activityData['homeLogo'] = LiveActivityFileFromUrl(logoUrl);
        }
      }

      if (match.awayTeam.logoPath != null &&
          match.awayTeam.logoPath!.trim().isNotEmpty &&
          !match.awayTeam.logoPath!.contains('unknown')) {
        final logoUrl = AppUrls.teamLogoHigh(match.awayTeam.logoPath);
        if (logoUrl.isNotEmpty) {
          activityData['awayLogo'] = LiveActivityFileFromUrl(logoUrl);
        }
      }

      final targetActivityId = _activityIdMap[match.id] ?? match.id;

      try {
        await _liveActivities.updateActivity(
          targetActivityId,
          activityData,
          staleIn: const Duration(minutes: 15),
        );
      } catch (e) {
        debugPrint('Live Activity update error ($e), retrying without logo URLs...');
        activityData.remove('homeLogo');
        activityData.remove('awayLogo');

        await _liveActivities.updateActivity(
          targetActivityId,
          activityData,
          staleIn: const Duration(minutes: 15),
        );
      }

      debugPrint('Live Activity updated for match: ${match.id} (ActivityId: $targetActivityId)');

      if (match.status == MatchStatus.finished) {
        await endMatchActivity(match.id);
      }
    } catch (e) {
      debugPrint('Live Activity Service update error: $e');
    }
  }

  Future<void> endMatchActivity(String matchId) async {
    if (!Platform.isIOS) return;

    try {
      final targetActivityId = _activityIdMap[matchId] ?? matchId;
      await _liveActivities.endActivity(targetActivityId);
      _activityIdMap.remove(matchId);
      debugPrint('Live Activity ended for match: $matchId');
    } catch (e) {
      debugPrint('LiveActivityService end error: $e');
    }
  }

  Future<void> endAllActivities() async {
    if (!Platform.isIOS) return;

    try {
      await _liveActivities.endAllActivities();
      _activityIdMap.clear();
      debugPrint('All live activities ended.');
    } catch (e) {
      debugPrint('Live Activity Service end all error: $e');
    }
  }
}

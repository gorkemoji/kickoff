import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:kickoff/app/feature/match_detail/presentation/view/match_detail_screen.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';
import 'package:kickoff/core/util/navigator_util.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin _notificationsPlugin = FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(requestAlertPermission: true, requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(android: androidSettings, iOS: iosSettings);
    await _notificationsPlugin.initialize(settings: initSettings,
      onDidReceiveNotificationResponse: (response) => _handleNotificationTap(response.payload)
    );

    _initialized = true;
  }

  Future<bool> requestPermission() async {
    await init();
    final iosPlugin = _notificationsPlugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
    if (iosPlugin != null) {
      final granted = await iosPlugin.requestPermissions(alert: true, badge: true, sound: true);
      return granted ?? false;
    }
    return true;
  }

  Future<void> showMatchNotification({required int id, required String matchId, required String title, required String body}) async {
    await init();

    const androidDetails = AndroidNotificationDetails('kickoff_matches', 'Match Notifications',
      channelDescription: 'Notifications for favorite team matches',
      importance: Importance.max, priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails(presentAlert: true, presentBadge: true, presentSound: true);
    const details = NotificationDetails(android: androidDetails, iOS: iosDetails);

    await _notificationsPlugin.show(id: id, title: title, body: body, notificationDetails: details, payload: matchId);
  }

  void _handleNotificationTap(String? payload) {
    if (payload == null || payload.isEmpty) return;

    final context = NavigatorUtil.context;
    if (context == null || !context.mounted) return;

    final targetMatch = MatchItem(id: payload, status: MatchStatus.upcoming, statusDescription: 'NS',
      homeTeam: const MatchTeam(id: '', name: 'Home'),
      awayTeam: const MatchTeam(id: '', name: 'Away'),
    );

    NavigatorUtil.push(context, MatchDetailScreen(match: targetMatch));
  }
}
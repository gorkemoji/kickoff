import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:kickoff/app/feature/match_detail/presentation/view/match_detail_view.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:material_ui/material_ui.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  final FlutterLocalNotificationsPlugin _notificationsPlugin = FlutterLocalNotificationsPlugin();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;

    tz.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(android: androidSettings, iOS: iosSettings);

    await _notificationsPlugin.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: (response) => _handleNotificationTap(response.payload),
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

  Future<bool> isPermissionGranted() async {
    await init();
    final iosPlugin = _notificationsPlugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
    if (iosPlugin != null) {
      final permissions = await iosPlugin.checkPermissions();
      return permissions?.isEnabled ?? false;
    }
    return true;
  }

  Future<void> scheduleMatchStartNotification({
    required int id,
    required String matchId,
    required String homeTeamName,
    required String awayTeamName,
    String? homeLogo,
    String? awayLogo,
    required DateTime matchStartTime,
  }) async {
    await requestPermission();

    const title = 'Match Starting Soon!';
    final body = '$homeTeamName vs $awayTeamName starts in 15 minutes. Touch to view live details.';
    final isoTime = matchStartTime.toUtc().toIso8601String();
    final payload = '$matchId|$homeTeamName|$awayTeamName|${homeLogo ?? ''}|${awayLogo ?? ''}|$isoTime';

    final notificationId = id & 0x7FFFFFFF;
    final scheduledDate = matchStartTime.subtract(const Duration(minutes: 15));
    final now = DateTime.now();

    const androidDetails = AndroidNotificationDetails(
      'kickoff_matches',
      'Match Notifications',
      channelDescription: 'Notifications for favorite team matches',
      importance: Importance.max,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      presentBanner: true,
      presentList: true,
    );

    const details = NotificationDetails(android: androidDetails, iOS: iosDetails);

    if (scheduledDate.isAfter(now)) {
      final tzScheduledDate = tz.TZDateTime.from(scheduledDate, tz.local);
      await _notificationsPlugin.zonedSchedule(
        id: notificationId,
        title: title,
        body: body,
        scheduledDate: tzScheduledDate,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        payload: payload,
      );
      debugPrint('Scheduled notification for 15 mins before match: $tzScheduledDate');
    } else {
      await showMatchNotification(id: id, matchId: payload, title: title, body: body);
    }
  }

  Future<void> cancelNotification(int id) async {
    await init();
    final notificationId = id & 0x7FFFFFFF;
    await _notificationsPlugin.cancel(id: notificationId);
  }

  Future<void> showMatchNotification({
    required int id,
    required String matchId,
    required String title,
    required String body,
  }) async {
    await requestPermission();

    const androidDetails = AndroidNotificationDetails(
      'kickoff_matches',
      'Match Notifications',
      channelDescription: 'Notifications for favorite team matches',
      importance: Importance.max,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      presentBanner: true,
      presentList: true,
    );

    const details = NotificationDetails(android: androidDetails, iOS: iosDetails);
    final notificationId = id & 0x7FFFFFFF;

    try {
      await _notificationsPlugin.show(
        id: notificationId,
        title: title,
        body: body,
        notificationDetails: details,
        payload: matchId,
      );
      debugPrint('Local notification shown: $title - $body');
    } catch (e) {
      debugPrint('Local notification error: $e');
    }

    final uid = _auth.currentUser?.uid;
    if (uid != null) {
      try {
        await _firestore.collection('users').doc(uid).collection('notifications').add({
          'id': notificationId,
          'matchId': matchId,
          'title': title,
          'body': body,
          'createdAt': FieldValue.serverTimestamp(),
          'isRead': false,
        });
        debugPrint('Notification saved to Firestore.');
      } catch (e) {
        debugPrint('Firestore notification record error: $e');
      }
    }
  }

  Stream<List<Map<String, dynamic>>> getUserNotificationsStream() {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return Stream.value([]);

    return _firestore
        .collection('users')
        .doc(uid)
        .collection('notifications')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map((doc) {
            final data = doc.data();
            data['docId'] = doc.id;
            return data;
          }).toList(),
        );
  }

  void _handleNotificationTap(String? payload) {
    if (payload == null || payload.isEmpty) return;

    final context = NavigatorUtil.context;
    if (context == null || !context.mounted) return;

    final parts = payload.split('|');
    final matchId = parts[0];
    final homeName = parts.length > 1 ? parts[1] : 'Home';
    final awayName = parts.length > 2 ? parts[2] : 'Away';
    final homeLogo = (parts.length > 3 && parts[3].isNotEmpty) ? parts[3] : null;
    final awayLogo = (parts.length > 4 && parts[4].isNotEmpty) ? parts[4] : null;
    final startTimeStr = (parts.length > 5 && parts[5].isNotEmpty) ? parts[5] : null;

    DateTime? startTime;
    if (startTimeStr != null) {
      startTime = DateTime.tryParse(startTimeStr);
    }

    final targetMatch = MatchItem(
      id: matchId,
      status: MatchStatus.upcoming,
      statusDescription: 'NS',
      homeTeam: MatchTeam(id: '', name: homeName, logoPath: homeLogo),
      awayTeam: MatchTeam(id: '', name: awayName, logoPath: awayLogo),
      startTime: startTime,
    );

    NavigatorUtil.push(context, MatchDetailView(match: targetMatch));
  }
}
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/feature/matches/domain/helper/status_helper.dart';

abstract class MatchesCacheHelper {
  // bugün ve canlı maç var: 60 saniye
  // bugün ve canlı maç yok: 10 dakika
  // geçmiş günlerin maçları: 24 saat
  // gelecek günlerin maçları: 6 saat
  static Duration calculateTtl(String dateStr, dynamic rawData) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // dateStr formatı: YYYYMMDD
    if (dateStr.length < 8) return const Duration(minutes: 10);

    final year = int.tryParse(dateStr.substring(0, 4)) ?? now.year;
    final month = int.tryParse(dateStr.substring(4, 6)) ?? now.month;
    final day = int.tryParse(dateStr.substring(6, 8)) ?? now.day;
    final targetDay = DateTime(year, month, day);

    if (targetDay.isBefore(today)) {
      return const Duration(minutes: 15);
    } else if (targetDay.isAfter(today)) {
      return const Duration(minutes: 15);
    } else {
      final hasLive = hasLiveMatch(rawData);
      return hasLive ? const Duration(seconds: 30) : const Duration(minutes: 3);
    }
  }

  // json içinde canlı maç (1H, 2H, HT vb.) olup olmadığını kontrol eder
  static bool hasLiveMatch(dynamic rawData) {
    if (rawData is! Map) return false;
    final stages = rawData['Stages'];
    if (stages is! List) return false;

    for (final stage in stages) {
      if (stage is Map && stage['Events'] is List) {
        for (final event in stage['Events']) {
          if (event is Map) {
            final eps = event['Eps']?.toString() ?? '';
            final esid = event['Esid'] as int?;
            final status = StatusHelper.convertStatusFromApi(eps, esid);
            if (status == MatchStatus.live) return true;
          }
        }
      }
    }
    return false;
  }
}

import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/core/extension/date_extension.dart';

class MatchScoreHelper {
  /// Maçın durumuna göre ekranda gösterilecek skor ve tarih/saat metnini üretir
  static String formatScoreText(MatchItem match, {bool showDate = false}) {
    switch (match.status) {
      case MatchStatus.upcoming:
        if (match.startTime != null) {
          if (showDate) return match.startTime!.toFormattedDateTime(); // Örn: "29 Kas 18:00"
          return match.startTime!.toFormattedTime(); // Örn: "18:00"
        }
        return match.statusDescription;

      case MatchStatus.postponed:
        if (match.statusDescription == 'Canc.') return 'İptal';
        return 'Ertelendi';

      case MatchStatus.finished:
      case MatchStatus.live:
        final hScore = match.homeScore ?? 0;
        final aScore = match.awayScore ?? 0;
        if (match.statusDescription == 'AP' &&
            match.homePenaltyScore != null &&
            match.awayPenaltyScore != null) {
          return '$hScore - $aScore (${match.homePenaltyScore} - ${match.awayPenaltyScore})';
        }
        return '$hScore - $aScore';
    }
  }

  /// Maçın altındaki durum notunu üretir (Örn: "Uzatma", "Penaltı", "Hükmen", "45'")
  static String? formatStatusNote(MatchItem match) {
    if (match.isLive) {
      return match.statusDescription;
    }
    switch (match.statusDescription) {
      case 'AET':
        return 'Uzatma';
      case 'AP':
        return 'Penaltı';
      case 'AAW':
        return 'Hükmen';
      default:
        return null;
    }
  }
}

import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';

class MatchScoreHelper {
  /// Maçın durumuna göre ekranda gösterilecek skor metnini üretir (Örn: "2 - 1", "19:45", "İptal", "2 - 2 (5 - 4)")
  static String formatScoreText(MatchItem match) {
    switch (match.status) {
      case MatchStatus.upcoming:
        if (match.startTime != null) {
          final h = match.startTime!.hour.toString().padLeft(2, '0');
          final m = match.startTime!.minute.toString().padLeft(2, '0');
          return '$h:$m';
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

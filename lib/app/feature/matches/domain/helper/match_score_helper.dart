import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/core/extension/date_extension.dart';
import 'package:kickoff/core/localization/generated/app_localizations.dart';

class MatchScoreHelper {
  /// Maçın durumuna göre ekranda gösterilecek skor ve tarih/saat metnini üretir
  static String formatScoreText(
    MatchItem match, {
    required AppLocalizations l10n,
    String locale = 'en',
    bool showDate = false,
  }) {
    switch (match.status) {
      case MatchStatus.upcoming:
        if (match.startTime != null) {
          if (showDate) {
            return match.startTime!.toFormattedShortDate(locale: locale);
          }
          return match.startTime!.toFormattedTime();
        }
        return match.statusDescription;

      case MatchStatus.postponed:
        if (match.statusDescription == 'Canc.') return l10n.statusCanceled;
        return l10n.statusPostponed;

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

  /// Maçın altındaki durum notunu üretir (Dile göre dinamik yerelleştirme)
  static String? formatStatusNote(AppLocalizations l10n, MatchItem match) {
    if (match.isLive) {
      return match.statusDescription;
    }
    return switch (match.statusDescription) {
      'AET' => l10n.statusExtraTime,
      'AP' => l10n.statusPenalties,
      'AAW' => l10n.statusWalkover,
      'Canc.' => l10n.statusCanceled,
      'Postp.' => l10n.statusPostponed,
      _ => null,
    };
  }
}

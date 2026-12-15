import 'package:kickoff/app/feature/match_detail/presentation/util/h2h_summary.dart';
import 'package:kickoff/app/feature/matches/domain/entity/h2h_match_item.dart';

class H2hCalculatorUtil {
  // Türkçe karakter ve özel sembol temizleme metodu
  static String _normalize(String input) {
    return input
        .toLowerCase()
        .replaceAll('ş', 's')
        .replaceAll('ç', 'c')
        .replaceAll('ğ', 'g')
        .replaceAll('ü', 'u')
        .replaceAll('ö', 'o')
        .replaceAll('ı', 'i')
        .replaceAll('İ', 'i')
        .replaceAll(RegExp(r'[^a-z0-9]'), '');
  }

  // Takım kısaltmasını türetir (Varsa mevcut kısaltma, yoksa adının ilk 3 harfi)
  static String getAbbreviation(String? abbr, String teamName) {
    if (abbr != null && abbr.trim().isNotEmpty) return abbr.trim().toUpperCase();
    final cleanName = teamName.trim();
    if (cleanName.length >= 3) return cleanName.substring(0, 3).toUpperCase();
    return cleanName.toUpperCase();
  }

  static H2hSummary calculateSummary({
    required String homeName,
    required String awayName,
    required List<H2hMatchItem> pastMatches,
  }) {
    if (pastMatches.isEmpty) {
      return const H2hSummary(
        homePercent: 33,
        awayPercent: 33,
        drawPercent: 34,
        homeForm: [],
        awayForm: [],
      );
    }

    final total = pastMatches.length;
    int homeWins = 0;
    int awayWins = 0;

    final homeForm = <String>[];
    final awayForm = <String>[];

    final normHome = _normalize(homeName);

    for (final m in pastMatches) {
      final normMHome = _normalize(m.homeTeamName);

      final isHomeMatch = normMHome.contains(normHome) || normHome.contains(normMHome);

      if (m.homeScore > m.awayScore) {
        if (isHomeMatch) {
          homeWins++;
          if (homeForm.length < 5) homeForm.add('W');
          if (awayForm.length < 5) awayForm.add('L');
        } else {
          awayWins++;
          if (awayForm.length < 5) awayForm.add('W');
          if (homeForm.length < 5) homeForm.add('L');
        }
      } else if (m.awayScore > m.homeScore) {
        if (!isHomeMatch) {
          awayWins++;
          if (awayForm.length < 5) awayForm.add('W');
          if (homeForm.length < 5) homeForm.add('L');
        } else {
          homeWins++;
          if (homeForm.length < 5) homeForm.add('W');
          if (awayForm.length < 5) awayForm.add('L');
        }
      } else {
        if (homeForm.length < 5) homeForm.add('D');
        if (awayForm.length < 5) awayForm.add('D');
      }
    }

    final int homePercent = total > 0 ? ((homeWins / total) * 100).round() : 33;
    final int awayPercent = total > 0 ? ((awayWins / total) * 100).round() : 33;
    final int drawPercent = (100 - homePercent - awayPercent).clamp(0, 100);

    return H2hSummary(
      homePercent: homePercent,
      awayPercent: awayPercent,
      drawPercent: drawPercent,
      homeForm: homeForm,
      awayForm: awayForm,
    );
  }
}

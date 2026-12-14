abstract class AppUrls {
  static const String _liveScoreCdn = 'https://lsm-static-prod.livescore.com';
  static const String _liveScoreStorageCdn = 'https://storage.livescore.com';

  /// Generates team logo URL in high resolution
  static String teamLogoHigh(String? path) {
    if (path == null || path.trim().isEmpty) return '';
    final cleanPath = path.trim();
    if (cleanPath.startsWith('http')) return cleanPath;
    return '$_liveScoreStorageCdn/images/team/high/$cleanPath';
  }

  /// Generates team logo URL in medium resolution
  static String teamLogoMedium(String? path) {
    if (path == null || path.trim().isEmpty) return '';
    final cleanPath = path.trim();
    if (cleanPath.startsWith('http')) return cleanPath;
    return '$_liveScoreCdn/medium/$cleanPath';
  }

  /// Generates competition/leagues badge URL in high resolution
  static String competitionBadgeHigh(String? path) {
    if (path == null || path.trim().isEmpty) return '';
    final cleanPath = path.trim();
    if (cleanPath.startsWith('http')) return cleanPath;
    return '$_liveScoreStorageCdn/images/competition/high/$cleanPath';
  }
}
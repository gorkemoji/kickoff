abstract class AppUrls {
  static const String _liveScoreCdn = 'https://lsm-static-prod.livescore.com';
  static const String _liveScoreStorageCdn = 'https://storage.livescore.com';

  /// Generates team logo URL in high resolution
  static String teamLogoHigh(String? path) {
    if (path == null || path.trim().isEmpty) return '';
    var cleanPath = path.trim();
    if (cleanPath.startsWith('http')) return cleanPath;
    if (cleanPath.startsWith('/')) cleanPath = cleanPath.substring(1);
    final rawUrl = '$_liveScoreCdn/medium/$cleanPath';
    return 'https://wsrv.nl/?url=$rawUrl';
  }

  /// Generates team logo URL in medium resolution
  static String teamLogoMedium(String? path) {
    if (path == null || path.trim().isEmpty) return '';
    var cleanPath = path.trim();
    if (cleanPath.startsWith('http')) return cleanPath;
    if (cleanPath.startsWith('/')) cleanPath = cleanPath.substring(1);
    final rawUrl = '$_liveScoreCdn/medium/$cleanPath';
    return 'https://wsrv.nl/?url=$rawUrl';
  }

  /// Generates competition/leagues badge URL in high resolution
  static String competitionBadgeHigh(String? path) {
    if (path == null || path.trim().isEmpty) return '';
    var cleanPath = path.trim();
    if (cleanPath.startsWith('http')) return cleanPath;
    if (cleanPath.startsWith('/')) cleanPath = cleanPath.substring(1);
    final rawUrl = '$_liveScoreStorageCdn/images/competition/high/$cleanPath';
    return 'https://wsrv.nl/?url=$rawUrl';
  }
}
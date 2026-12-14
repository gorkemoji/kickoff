class CountryFlagUtil {
  static String getFlagEmoji(String? countryOrCode) {
    if (countryOrCode == null || countryOrCode.trim().isEmpty) return '⚽';
    final clean = countryOrCode.trim().toLowerCase();

    switch (clean) {
      case 'turkiye':
      case 'turkey':
      case 'tur':
        return '🇹🇷';
      case 'england':
      case 'eng':
      case 'united kingdom':
      case 'uk':
        return '🏴󠁧󠁢󠁥󠁮󠁧󠁿';
      case 'spain':
      case 'esp':
      case 'espanol':
        return '🇪🇸';
      case 'italy':
      case 'ita':
      case 'italia':
        return '🇮🇹';
      case 'germany':
      case 'ger':
      case 'deu':
      case 'deutschland':
        return '🇩🇪';
      case 'france':
      case 'fra':
      case 'fre':
        return '🇫🇷';
      case 'netherlands':
      case 'ned':
      case 'holland':
        return '🇳🇱';
      case 'portugal':
      case 'por':
        return '🇵🇹';
      case 'argentina':
      case 'arg':
        return '🇦🇷';
      case 'brazil':
      case 'bra':
      case 'brasil':
        return '🇧🇷';
      case 'belgium':
      case 'bel':
        return '🇧🇪';
      case 'montenegro':
      case 'mne':
        return '🇲🇪';
      case 'belarus':
      case 'blr':
        return '🇧🇾';
      case 'czech republic':
      case 'cze':
        return '🇨🇿';
      case 'guadeloupe':
      case 'glp':
        return '🇬🇵';
      case 'scotland':
      case 'sco':
        return '🏴󠁧󠁢󠁳󠁣󠁴󠁿';
      case 'wales':
      case 'wal':
        return '🏴󠁧󠁢󠁷󠁬󠁳󠁿';
      case 'croatia':
      case 'hrv':
      case 'cro':
        return '🇭🇷';
      case 'serbia':
      case 'srb':
        return '🇷🇸';
      case 'greece':
      case 'gre':
        return '🇬🇷';
      case 'usa':
      case 'united states':
        return '🇺🇸';
      default:
        return '🌐';
    }
  }
}

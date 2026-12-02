import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';

class StatusHelper {
  // apidaki eps metni ve esid aşama kodundan durum enumı türetilir
  static MatchStatus convertStatusFromApi(String eps, [int? esid]) {
    if (eps == 'FT' || eps == 'AET' || eps == 'AP' || eps == 'AAW' || esid == 3 || esid == 6) return MatchStatus.finished;
    if (eps == 'Canc.' || eps == 'Postp.' || eps == 'Susp.' || eps == '56') return MatchStatus.postponed;
    if (eps == 'NS' || esid == 1) return MatchStatus.upcoming;

    // diğer tüm durumlar (1H, 2H, HT, 45' vb.) canlı kabul edilir
    return MatchStatus.live;
  }
}
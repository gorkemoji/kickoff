import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';

class StatusHelper {
  // apidaki eps metni ve esid aşama kodundan durum enumı türetilir
  static MatchStatus convertStatusFromApi(String eps, [int? esid]) {
    final cleanEps = eps.trim().toUpperCase();

    // biten maçlar (FT=Full Time, AET=After Extra Time, AP=After Penalties, AAW=Awarded)
    if (cleanEps == 'FT' || cleanEps == 'AET' || cleanEps == 'AP' || cleanEps == 'AAW' || esid == 6) return MatchStatus.finished;

    // iptal / ertelenen maçlar (Canc=Canceled, Postp=Postponed, Susp=Suspended)
    if (cleanEps == 'CANC.' || cleanEps == 'POSTP.' || cleanEps == 'SUSP.' || cleanEps == 'CANC' || cleanEps == 'POSTP' || esid == 56) return MatchStatus.postponed;

    // başlamamış maçlar (NS=Not Started)
    if (cleanEps == 'NS' || (esid == 1 && cleanEps != 'HT' && !cleanEps.contains("'"))) return MatchStatus.upcoming;

    // diğer tüm canlı durumlar (1H, 2H, HT, 45', 52', 90+3' vb.)
    return MatchStatus.live;
  }
}
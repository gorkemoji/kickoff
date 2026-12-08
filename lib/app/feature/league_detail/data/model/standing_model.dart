import 'package:kickoff/app/feature/league_detail/domain/entity/standing_item.dart';

class StandingModel {
  static List<StandingItem> fromJson(Map<String, dynamic> json) {
    final List<StandingItem> items = [];
    final leagueTable = json['LeagueTable'] as Map<String, dynamic>?;

    if (leagueTable == null) return items;

    final lList = leagueTable['L'] as List<dynamic>? ?? [];
    if (lList.isEmpty) return items;

    final firstL = lList.first as Map<String, dynamic>? ?? {};
    final tablesList = firstL['Tables'] as List<dynamic>? ?? [];
    if (tablesList.isEmpty) return items;

    final firstTable = tablesList.first as Map<String, dynamic>? ?? {};
    final teamList = firstTable['team'] as List<dynamic>? ?? [];

    for (final raw in teamList) {
      if (raw is Map<String, dynamic>) {
        final rnk = raw['rnk'] as int? ?? 0;
        final tid = raw['Tid']?.toString() ?? raw['TID']?.toString() ?? '189';
        final tnm = raw['Tnm']?.toString() ?? raw['Snm']?.toString() ?? 'Team';
        final img = raw['Img']?.toString();
        final pld = raw['pld'] as int? ?? 0;
        final win = raw['win'] as int? ?? 0;
        final drw = raw['drw'] as int? ?? 0;
        final lst = raw['lst'] as int? ?? 0;
        final gd = raw['gd'] as int? ?? 0;
        final pts = raw['pts'] as int? ?? 0;

        items.add(
          StandingItem(rank: rnk, teamId: tid, teamName: tnm, teamLogo: img, played: pld, win: win,
            draw: drw, loss: lst, goalDifference: gd, points: pts,
          ),
        );
      }
    }

    items.sort((a, b) => a.rank.compareTo(b.rank));
    return items;
  }
}
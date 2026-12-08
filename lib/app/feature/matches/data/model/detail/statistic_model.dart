import 'package:kickoff/app/feature/matches/domain/entity/statistic_item.dart';

class StatisticModel {
  static List<StatisticItem> fromJson(Map<String, dynamic> json) {
    final rawStats = json['Stat'] as List<dynamic>? ?? [];
    if (rawStats.length < 2) return [];

    Map homeStat = {};
    Map awayStat = {};

    for (final s in rawStats) {
      if (s is Map) {
        if (s['Tnb'] == 1) homeStat = s;
        if (s['Tnb'] == 2) awayStat = s;
      }
    }

    final List<StatisticItem> items = [];

    void addStat(String label, String key) {
      final hVal = homeStat[key] as int? ?? 0;
      final aVal = awayStat[key] as int? ?? 0;
      if (hVal > 0 || aVal > 0) {
        items.add(StatisticItem(label: label, homeValue: hVal, awayValue: aVal));
      }
    }

    addStat('Possession (%)', 'Pss');
    addStat('Shots on Target', 'Shon');
    addStat('Shots off Target', 'Shof');
    addStat('Blocked Shots', 'Shbl');
    addStat('Corners', 'Cos');
    addStat('Fouls', 'Fls');
    addStat('Yellow Cards', 'Ycs');
    addStat('Red Cards', 'Rcs');

    return items;
  }
}
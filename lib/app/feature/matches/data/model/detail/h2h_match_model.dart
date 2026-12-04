import 'package:kickoff/app/feature/matches/domain/entity/h2h_match_item.dart';
import 'package:kickoff/core/extension/api_date_parsing_extension.dart';

class H2hMatchModel {
  static List<H2hMatchItem> fromJson(Map<String, dynamic> json) {
    final List<H2hMatchItem> items = [];
    final h2hList = json['H2H'] as List<dynamic>? ?? [];

    for (final raw in h2hList) {
      if (raw is Map<String, dynamic>) {
        final id = raw['Eid']?.toString() ?? '';
        final tr1 = int.tryParse(raw['Tr1']?.toString() ?? '') ?? 0;
        final tr2 = int.tryParse(raw['Tr2']?.toString() ?? '') ?? 0;
        final esd = raw['Esd']?.toString();

        String homeName = 'Home';
        final t1List = raw['T1'] as List?;
        if (t1List != null && t1List.isNotEmpty && t1List.first is Map) {
          homeName = t1List.first['Nm']?.toString() ?? 'Home';
        }

        String awayName = 'Away';
        final t2List = raw['T2'] as List?;
        if (t2List != null && t2List.isNotEmpty && t2List.first is Map) {
          awayName = t2List.first['Nm']?.toString() ?? 'Away';
        }

        String? leagueName;
        final stg = raw['Stg'] as Map?;
        if (stg != null) leagueName = stg['Snm']?.toString() ?? stg['Sdn']?.toString();

        items.add(H2hMatchItem(id: id, homeTeamName: homeName, awayTeamName: awayName,
          homeScore: tr1, awayScore: tr2,
          date: esd.parseEsd(), leagueName: leagueName,
        ));
      }
    }

    return items;
  }
}
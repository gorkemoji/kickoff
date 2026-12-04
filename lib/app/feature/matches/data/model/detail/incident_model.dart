import 'package:kickoff/app/feature/matches/domain/entity/incident_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/incident_type.dart';

class IncidentModel {
  static List<IncidentItem> fromJson(Map<String, dynamic> json) {
    final List<IncidentItem> items = [];
    final incsMap = json['Incs'] as Map<String, dynamic>?;

    if (incsMap == null) return items;

    incsMap.forEach((halfKey, halfList) {
      if (halfList is List) {
        for (final rawIncident in halfList) {
          if (rawIncident is Map) {
            final min = rawIncident['Min'] as int? ?? 0;
            final teamNum = rawIncident['Nm'] as int? ?? 1;

            // incs kümesi taranır
            final subIncs = rawIncident['Incs'] as List?;
            if (subIncs != null && subIncs.isNotEmpty) {
              for (final sub in subIncs) {
                if (sub is Map) _parseAndAddIncident(sub, min, teamNum, items);
              }
            } else { _parseAndAddIncident(rawIncident, min, teamNum, items); }
          }
        }
      }
    });

    items.sort((a, b) => a.minute.compareTo(b.minute));
    return items;
  }

  static void _parseAndAddIncident(Map raw, int min, int teamNum, List<IncidentItem> items) {
    final it = raw['IT'] as int? ?? 0;
    final pn = raw['Pn']?.toString() ?? raw['Ln']?.toString() ?? 'Player';
    final sc = raw['Sc'] as List?;

    String? scoreText;
    if (sc != null && sc.length >= 2) scoreText = '${sc[0]} - ${sc[1]}';

    IncidentType type;

    switch (it) {
      case 36: type = IncidentType.goal;
      case 37: type = IncidentType.goal;
      case 43: type = IncidentType.yellowCard;
      case 45: type = IncidentType.redCard;
      case 63: type = IncidentType.substitution;
      default: type = IncidentType.unknown;
    }

    items.add(IncidentItem(minute: min, teamNumber: teamNum, type: type,
      playerName: pn, score: scoreText,
    ));
  }
}
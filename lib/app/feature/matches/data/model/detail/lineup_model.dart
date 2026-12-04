import 'package:kickoff/app/feature/matches/domain/entity/lineup_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/player_item.dart';

class LineupModel {
  static LineupItem fromJson(Map<String, dynamic> json) {
    final rawLu = json['Lu'] as List<dynamic>? ?? [];

    List<PlayerItem> homeStarting11 = [];
    List<PlayerItem> homeSubstitutes = [];
    String? homeCoach;

    List<PlayerItem> awayStarting11 = [];
    List<PlayerItem> awaySubstitutes = [];
    String? awayCoach;

    for (final teamData in rawLu) {
      if (teamData is Map) {
        final tnb = teamData['Tnb'] as int? ?? 1;
        final rawPlayers = teamData['Ps'] as List<dynamic>? ?? [];

        for (final p in rawPlayers) {
          if (p is Map) {
            final name = p['Pn']?.toString() ?? p['Ln']?.toString() ?? 'Player';
            final num = p['Pnum'] as int?;
            final pos = p['Pon']?.toString() ?? '';
            final isSub = p['Sub'] as bool? ?? false;

            if (pos == 'COACH') {
              if (tnb == 1) { homeCoach = name; }
              else { awayCoach = name; }
            } else {
              final player = PlayerItem(name: name, number: num, position: pos, isSubstitute: isSub);

              if (tnb == 1) {
                if (isSub) { homeSubstitutes.add(player); }
                else { homeStarting11.add(player); }
              } else {
                if (isSub) { awaySubstitutes.add(player); }
                else { awayStarting11.add(player); }
              }
            }
          }
        }
      }
    }

    return LineupItem(
      homeStarting11: homeStarting11,
      homeSubstitutes: homeSubstitutes,
      homeCoach: homeCoach,
      awayStarting11: awayStarting11,
      awaySubstitutes: awaySubstitutes,
      awayCoach: awayCoach,
    );
  }
}
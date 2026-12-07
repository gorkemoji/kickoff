import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';
import 'package:kickoff/app/feature/team_detail/domain/entity/team_detail_item.dart';
import 'package:kickoff/core/extension/api_date_parsing_extension.dart';

TeamDetailItem parseTeamDetailJson(Map<String, dynamic> json) {
  final map = Map<String, dynamic>.from(json);
  final id = map['ID']?.toString() ?? '';
  final name = map['Nm']?.toString() ?? 'Team';
  final abbr = map['Abr']?.toString() ?? '';
  final img = map['Img']?.toString();
  final country = map['CoNm']?.toString() ?? '';

  final stages = map['Stages'] as List<dynamic>? ?? [];

  final pastMatches = <MatchItem>[];
  final upcomingMatches = <MatchItem>[];
  final last5Form = <String>[];

  for (final s in stages) {
    if (s is Map) {
      final sMap = Map<String, dynamic>.from(s);
      final events = sMap['Events'] as List<dynamic>? ?? [];

      for (final e in events) {
        if (e is Map) {
          final eMap = Map<String, dynamic>.from(e);
          final match = _parseEventToMatchItem(eMap);
          if (match.status == MatchStatus.finished) {
            pastMatches.add(match);

            if (last5Form.length < 5) {
              final isHome = match.homeTeam.name.toLowerCase().contains(name.toLowerCase());
              final homeScore = match.homeScore ?? 0;
              final awayScore = match.awayScore ?? 0;

              if (homeScore == awayScore) { last5Form.add('D'); }
              else if ((isHome && homeScore > awayScore) || (!isHome && awayScore > homeScore)) {
                last5Form.add('W');
              } else { last5Form.add('L'); }
            }
          } else if (match.status == MatchStatus.upcoming) { upcomingMatches.add(match); }
        }
      }
    }
  }

  pastMatches.sort((a, b) => (b.startTime ?? DateTime.now()).compareTo(a.startTime ?? DateTime.now()));
  upcomingMatches.sort((a, b) => (a.startTime ?? DateTime.now()).compareTo(b.startTime ?? DateTime.now()));

  return TeamDetailItem(
    id: id, name: name, abbreviation: abbr, logoUrl: img,
    country: country, last5Form: last5Form,
    pastMatches: pastMatches.take(15).toList(),
    upcomingMatches: upcomingMatches.take(15).toList(),
  );
}

MatchItem _parseEventToMatchItem(Map<String, dynamic> e) {
  final eid = e['Eid']?.toString() ?? '';
  final eps = e['Eps']?.toString() ?? 'NS';
  final epr = int.tryParse(e['Epr']?.toString() ?? '0') ?? 0;
  final esid = int.tryParse(e['Esid']?.toString() ?? '0') ?? 0;

  MatchStatus status = MatchStatus.upcoming;
  if (eps == 'FT' || eps == 'AET' || eps == 'AP' || eps == 'FT_PEN' || epr == 2 || esid == 6) { status = MatchStatus.finished; }
  else if (eps == 'NS' || (epr == 0 && esid == 1)) { status = MatchStatus.upcoming; }
  else { status = MatchStatus.live; }

  final t1List = e['T1'] as List<dynamic>? ?? [];
  final t2List = e['T2'] as List<dynamic>? ?? [];

  final t1 = t1List.isNotEmpty && t1List.first is Map
      ? Map<String, dynamic>.from(t1List.first as Map)
      : <String, dynamic>{};
  final t2 = t2List.isNotEmpty && t2List.first is Map
      ? Map<String, dynamic>.from(t2List.first as Map)
      : <String, dynamic>{};

  final homeTeam = MatchTeam(id: t1['ID']?.toString() ?? '', name: t1['Nm']?.toString() ?? 'Home Team',
    logoPath: t1['Img']?.toString(), abbreviation: t1['Abr']?.toString(),
  );

  final awayTeam = MatchTeam(id: t2['ID']?.toString() ?? '', name: t2['Nm']?.toString() ?? 'Away Team',
    logoPath: t2['Img']?.toString(), abbreviation: t2['Abr']?.toString(),
  );

  final tr1Str = e['Tr1']?.toString();
  final tr2Str = e['Tr2']?.toString();

  final homeScore = tr1Str != null ? int.tryParse(tr1Str) : null;
  final awayScore = tr2Str != null ? int.tryParse(tr2Str) : null;

  DateTime? startTime;
  final esd = e['Esd']?.toString();
  if (esd != null) startTime = esd.parseEsd();

  return MatchItem(
    id: eid, status: status, statusDescription: eps,
    homeTeam: homeTeam, awayTeam: awayTeam,
    homeScore: homeScore, awayScore: awayScore, startTime: startTime,
  );
}
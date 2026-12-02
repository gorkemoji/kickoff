import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';

class MatchTeamModel {
  final String id;
  final String name;
  final String? img;

  MatchTeamModel({required this.id, required this.name, this.img});

  factory MatchTeamModel.fromJson(dynamic json) {
    if (json == null) return MatchTeamModel(id: '', name: 'Unknown Team');

    // api bazen t1 (takım 1) değerini doğrudan nesne, bazen liste şeklinde döndüğünden kontrollü çevirme yapılır
    Map<String, dynamic> map;
    if (json is List && json.isNotEmpty) { map = json.first as Map<String, dynamic>; }
    else if (json is Map<String, dynamic>) { map = json; }
    else { return MatchTeamModel(id: '', name: 'Unknown Team'); }

    return MatchTeamModel(id: map['ID']?.toString() ?? '', name: map['Nm']?.toString() ?? '', img: map['Img']?.toString());
  }

  MatchTeam toEntity() => MatchTeam(id: id, name: name, logoPath: img);
}
import 'package:kickoff/app/feature/matches/data/model/match_team_model.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/helper/status_helper.dart';
import 'package:kickoff/core/extension/api_date_parsing_extension.dart';

class MatchItemModel {
  final String eid;
  final MatchTeamModel homeTeam;
  final MatchTeamModel awayTeam;
  final int? tr1; // skor 1
  final int? tr2; // skor 2
  final int? trp1; // penaltı skor 1
  final int? trp2; // penaltı skor 2
  final String eps; // durum kodu
  final int? esid;
  final String? esd;
  final String? ernInf;

  MatchItemModel({
    required this.eid,
    required this.homeTeam,
    required this.awayTeam,
    this.tr1,
    this.tr2,
    this.trp1,
    this.trp2,
    required this.eps,
    this.esid,
    this.esd,
    this.ernInf,
  });

  factory MatchItemModel.fromJson(Map<String, dynamic> json) {
    return MatchItemModel(
      eid: json['Eid']?.toString() ?? '',
      homeTeam: MatchTeamModel.fromJson(json['T1']),
      awayTeam: MatchTeamModel.fromJson(json['T2']),
      tr1: int.tryParse(json['Tr1']?.toString() ?? ''),
      tr2: int.tryParse(json['Tr2']?.toString() ?? ''),
      trp1: int.tryParse(json['Trp1']?.toString() ?? ''),
      trp2: int.tryParse(json['Trp2']?.toString() ?? ''),
      eps: json['Eps']?.toString() ?? 'NS',
      esid: json['Esid'] as int?,
      esd: json['Esd']?.toString(),
      ernInf: json['ErnInf']?.toString(),
    );
  }

  MatchItem toEntity({String? leagueName}) {
    return MatchItem(
      id: eid,
      leagueName: leagueName,
      roundInfo: ernInf,
      homeTeam: homeTeam.toEntity(),
      awayTeam: awayTeam.toEntity(),
      homeScore: tr1,
      awayScore: tr2,
      homePenaltyScore: trp1,
      awayPenaltyScore: trp2,
      status: StatusHelper.convertStatusFromApi(eps, esid),
      statusDescription: eps,
      startTime: esd.parseEsd(), // date extensionı kullanılıp tarih ayıklandı
    );
  }
}
import 'package:kickoff/app/feature/matches/data/model/match_item_model.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';

class MatchGroupModel {
  final String sid;
  final String snm;
  final String cnm;
  final String ccd;
  final String scd;
  final String? badgeUrl;
  final List<MatchItemModel> events;

  MatchGroupModel({
    required this.sid,
    required this.snm,
    required this.cnm,
    required this.ccd,
    required this.scd,
    this.badgeUrl,
    required this.events,
  });

  factory MatchGroupModel.fromJson(Map<String, dynamic> json) { // stages nesnesini okuyup events dizisini matchitemmodel nesnesi yapar
    final rawEvents = json['Events'] as List<dynamic>? ?? [];

    return MatchGroupModel( //jsondan ayıklayıp kendi tipinde döner
      sid: json['Sid']?.toString() ?? '',
      snm: json['Snm']?.toString() ?? '',
      cnm: json['Cnm']?.toString() ?? '',
      ccd: json['Ccd']?.toString() ?? '',
      scd: json['Scd']?.toString() ?? '',
      badgeUrl: json['badgeUrl']?.toString(),
      events: rawEvents.map((e) {
        final map = e is Map<String, dynamic> ? e : Map<String, dynamic>.from(e as Map);
        return MatchItemModel.fromJson(map);
      }).toList(),
    );
  }

  MatchGroup toEntity() { // entitye çevirir
    return MatchGroup(stageId: sid, leagueName: snm, country: cnm, countryCode: ccd,
      stageCode: scd, badgeUrl: badgeUrl,
      matches: events.map((e) => e.toEntity()).toList(),
    );
  }
}
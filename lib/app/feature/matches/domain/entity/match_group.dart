import 'package:equatable/equatable.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';

class MatchGroup extends Equatable { // maçlar stages bölünmüş olarak gelir, burada ayıklanır, bir lig
  final String stageId;
  final String leagueName;
  final String country;
  final String countryCode; // 'england' (Ccd)
  final String stageCode;   // 'premier-leagues' (Scd)
  final String? badgeUrl;
  final List<MatchItem> matches;

  const MatchGroup({
    required this.stageId,
    required this.leagueName,
    required this.country,
    required this.countryCode,
    required this.stageCode,
    this.badgeUrl,
    required this.matches,
  });

  @override
  List<Object?> get props => [stageId, leagueName, country, countryCode, stageCode, badgeUrl, matches];
}
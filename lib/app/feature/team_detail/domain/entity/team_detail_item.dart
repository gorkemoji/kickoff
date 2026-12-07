import 'package:equatable/equatable.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';

class TeamDetailItem extends Equatable {
  final String id;
  final String name;
  final String abbreviation;
  final String? logoUrl;
  final String country;
  final List<String> last5Form;
  final List<MatchItem> pastMatches;
  final List<MatchItem> upcomingMatches;

  const TeamDetailItem({
    required this.id,
    required this.name,
    required this.abbreviation,
    this.logoUrl,
    required this.country,
    required this.last5Form,
    required this.pastMatches,
    required this.upcomingMatches,
  });

  @override
  List<Object?> get props => [
    id, name, abbreviation,
    logoUrl, country, last5Form,
    pastMatches, upcomingMatches,
  ];
}
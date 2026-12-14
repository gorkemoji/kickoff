import 'package:equatable/equatable.dart';

class MatchTeam extends Equatable {
  final String id;
  final String name;
  final String? logoPath;
  final String? abbreviation; // Abr
  final String? firstColor; // Fc
  final String? country; // CoNm

  const MatchTeam({
    required this.id,
    required this.name,
    this.logoPath,
    this.abbreviation,
    this.firstColor,
    this.country,
  });

  @override
  List<Object?> get props => [id, name, logoPath, abbreviation, firstColor, country];
}

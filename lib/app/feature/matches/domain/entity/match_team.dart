import 'package:equatable/equatable.dart';

class MatchTeam extends Equatable { // takımın id, adı ve varsa logosunu tutan entity
  final String id;
  final String name;
  final String? logoPath;

  const MatchTeam({required this.id, required this.name, this.logoPath});

  @override
  List<Object?> get props => [id, name, logoPath];
}
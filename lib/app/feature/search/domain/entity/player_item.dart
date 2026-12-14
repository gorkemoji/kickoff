import 'package:equatable/equatable.dart';

class PlayerItem extends Equatable {
  final String id;
  final String name;
  final String? teamName;
  final String? country;
  final String? imageUrl;
  final String? logoPath;
  final String? firstColor;

  const PlayerItem({
    required this.id,
    required this.name,
    this.teamName,
    this.country,
    this.imageUrl,
    this.logoPath,
    this.firstColor,
  });

  @override
  List<Object?> get props => [id, name, teamName, country, imageUrl, logoPath, firstColor];
}
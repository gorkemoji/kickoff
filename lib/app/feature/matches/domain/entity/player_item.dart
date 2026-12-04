import 'package:equatable/equatable.dart';

class PlayerItem extends Equatable {
  final String name;
  final int? number;
  final String position; // "G", "D", "M", "F", "COACH"
  final bool isSubstitute;

  const PlayerItem({
    required this.name,
    this.number,
    this.position = '',
    this.isSubstitute = false,
  });

  @override
  List<Object?> get props => [name, number, position, isSubstitute];
}
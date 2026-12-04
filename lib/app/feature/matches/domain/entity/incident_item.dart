import 'package:equatable/equatable.dart';
import 'package:kickoff/app/feature/matches/domain/entity/incident_type.dart';

class IncidentItem extends Equatable {
  final int minute;
  final int teamNumber; // 1 = Home, 2 = Away
  final IncidentType type;
  final String playerName;
  final String? subPlayerName; // Değişiklikteki giren/çıkan oyuncu
  final String? score; // Gol anındaki skor (Örn: "1 - 0")

  const IncidentItem({
    required this.minute,
    required this.teamNumber,
    required this.type,
    required this.playerName,
    this.subPlayerName,
    this.score,
  });

  bool get isHome => teamNumber == 1;

  @override
  List<Object?> get props => [minute, teamNumber, type,
    playerName, subPlayerName, score,
  ];
}
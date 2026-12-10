import 'package:kickoff/app/feature/matches/domain/entity/incident_type.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class IncidentIconUtil {
  static Widget getIcon(IncidentType type) {
    switch (type) {
      case IncidentType.goal: return const Icon(PhosphorIcons.soccerBall, color: Colors.white, size: 18);
      case IncidentType.yellowCard:
        return Container(width: 10, height: 14, decoration: BoxDecoration(color: Colors.amber, borderRadius: .circular(2)));
      case IncidentType.redCard:
        return Container(width: 10, height: 14, decoration: BoxDecoration(color: Colors.red, borderRadius: .circular(2)));
      case IncidentType.substitution: return const Icon(PhosphorIcons.arrowsLeftRight, color: AppColors.accent, size: 18);
      case IncidentType.unknown: return const Icon(Icons.sports, size: 18, color: Colors.grey);
    }
  }
}
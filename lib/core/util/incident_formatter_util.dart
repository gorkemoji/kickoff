import 'package:kickoff/app/feature/matches/domain/entity/incident_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/incident_type.dart';
import 'package:material_ui/material_ui.dart';

class IncidentFormatterUtil {
  static String formatIncident(BuildContext context, IncidentItem incident) {
    final lang = Localizations.localeOf(context).languageCode;
    final isTr = lang == 'tr';
    final min = "${incident.minute}'";

    switch (incident.type) {
      case IncidentType.goal:
        final scoreText = incident.score != null ? ' (${incident.score})' : '';
        final label = isTr ? 'Gol' : 'Goal';
        return "$min $label: ${incident.playerName}$scoreText";

      case IncidentType.yellowCard:
        final label = isTr ? 'Sarı Kart' : 'Yellow Card';
        return "$min $label: ${incident.playerName}";

      case IncidentType.redCard:
        final label = isTr ? 'Kırmızı Kart' : 'Red Card';
        return "$min $label: ${incident.playerName}";

      case IncidentType.substitution:
        final label = isTr ? 'Oyuncu Değişikliği' : 'Substitution';
        final subText = incident.subPlayerName != null
            ? (isTr ? ' (Giren: ${incident.subPlayerName})' : ' (In: ${incident.subPlayerName})')
            : '';
        return "$min $label: ${incident.playerName}$subText";

      default:
        final label = isTr ? 'Olay' : 'Event';
        return "$min $label: ${incident.playerName}";
    }
  }

  static String matchStarted(BuildContext context) {
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    return isTr ? "1' Maç Başladı" : "1' Match Started";
  }

  static String halfTime(BuildContext context) {
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    return isTr ? "Devre Arası (HT)" : "Half Time (HT)";
  }

  static String fullTime(BuildContext context) {
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    return isTr ? "Maç Bitti (FT)" : "Full Time (FT)";
  }
}
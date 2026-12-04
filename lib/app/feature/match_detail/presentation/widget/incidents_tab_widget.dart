import 'package:kickoff/app/feature/match_detail/presentation/widget/incident_card_widget.dart';
import 'package:kickoff/app/feature/matches/domain/entity/incident_item.dart';
import 'package:kickoff/core/widget/base_not_found_widget.dart';
import 'package:material_ui/material_ui.dart';

class IncidentsTabWidget extends StatelessWidget {
  final List<IncidentItem> incidents;

  const IncidentsTabWidget({super.key, required this.incidents});

  @override
  Widget build(BuildContext context) {
    if (incidents.isEmpty) return const BaseNotFoundWidget();

    return ListView.builder(padding: const .symmetric(vertical: 12), itemCount: incidents.length,
      itemBuilder: (context, index) => IncidentCardWidget(item: incidents[index]),
    );
  }
}
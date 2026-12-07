import 'package:kickoff/app/feature/league_detail/domain/entity/standing_item.dart';
import 'package:kickoff/app/feature/league_detail/presentation/widget/standing_header_row_widget.dart';
import 'package:kickoff/app/feature/league_detail/presentation/widget/standing_row_widget.dart';
import 'package:kickoff/core/widget/base_not_found_widget.dart';
import 'package:material_ui/material_ui.dart';

class StandingsTabWidget extends StatelessWidget {
  final List<StandingItem> standings;

  const StandingsTabWidget({super.key, required this.standings});

  @override
  Widget build(BuildContext context) {
    if (standings.isEmpty) return const BaseNotFoundWidget();

    return SingleChildScrollView(padding: const .all(16),
      child: Column(
        children: [
          const StandingHeaderRowWidget(),
          const SizedBox(height: 8),
          ...standings.map((item) => StandingRowWidget(item: item)),
        ],
      ),
    );
  }
}
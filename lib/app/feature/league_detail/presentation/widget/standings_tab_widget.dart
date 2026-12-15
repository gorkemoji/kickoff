import 'package:kickoff/app/feature/league_detail/domain/entity/standing_item.dart';
import 'package:kickoff/app/feature/league_detail/presentation/widget/standing_header_row_widget.dart';
import 'package:kickoff/app/feature/league_detail/presentation/widget/standing_row_widget.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/widget/base_not_found_widget.dart';
import 'package:material_ui/material_ui.dart';

class StandingsTabWidget extends StatelessWidget {
  final List<StandingItem> standings;

  const StandingsTabWidget({super.key, required this.standings});

  @override
  Widget build(BuildContext context) {
    if (standings.isEmpty) return const BaseNotFoundWidget();

    return Column(
      children: [
        const StandingHeaderRowWidget(),
        AppSpacing.xs.vertical,
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                ...standings.map((item) => StandingRowWidget(item: item)),
              ],
            ),
          ),
        )
      ],
    );
  }
}

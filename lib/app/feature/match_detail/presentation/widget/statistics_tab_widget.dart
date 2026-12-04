import 'package:kickoff/app/feature/match_detail/presentation/widget/statistic_bar_widget.dart';
import 'package:kickoff/app/feature/matches/domain/entity/statistic_item.dart';
import 'package:kickoff/core/widget/base_not_found_widget.dart';
import 'package:material_ui/material_ui.dart';

class StatisticsTabWidget extends StatelessWidget {
  final List<StatisticItem> statistics;

  const StatisticsTabWidget({super.key, required this.statistics});

  @override
  Widget build(BuildContext context) {
    if (statistics.isEmpty) return const BaseNotFoundWidget();

    return ListView.builder(padding: const EdgeInsets.all(16), itemCount: statistics.length,
      itemBuilder: (context, index) => StatisticBarWidget(stat: statistics[index]),
    );
  }
}
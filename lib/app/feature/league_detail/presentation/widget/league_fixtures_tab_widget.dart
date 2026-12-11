import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_card_widget.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/widget/base_not_found_widget.dart';
import 'package:material_ui/material_ui.dart';

class LeagueFixturesTabWidget extends StatelessWidget {
  final List<MatchItem> matches;
  final String leagueName;

  const LeagueFixturesTabWidget({super.key, required this.matches, required this.leagueName});

  @override
  Widget build(BuildContext context) {
    if (matches.isEmpty) return const BaseNotFoundWidget();

    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.sm.value),
      itemCount: matches.length,
      itemBuilder: (context, index) => MatchCardWidget(
        match: matches[index],
        leagueName: leagueName,
        showDate: true,
      ),
    );
  }
}

import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_card_widget.dart';
import 'package:kickoff/core/widget/base_not_found_widget.dart';
import 'package:material_ui/material_ui.dart';

class TeamMatchesListWidget extends StatelessWidget {
  final List<MatchItem> matches;
  final String? leagueName;

  const TeamMatchesListWidget({super.key, required this.matches, this.leagueName});

  @override
  Widget build(BuildContext context) {
    if (matches.isEmpty) return const BaseNotFoundWidget();

    return ListView.builder(padding: const .only(bottom: 16), itemCount: matches.length,
      itemBuilder: (context, index) => MatchCardWidget(match: matches[index], leagueName: leagueName ?? 'LEAGUE', showDate: true,
      ),
    );
  }
}
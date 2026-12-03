import 'package:kickoff/app/feature/matches/domain/entity/match_group.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_card_widget.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class LeagueMatchSectionWidget extends StatelessWidget {
  final MatchGroup group;

  const LeagueMatchSectionWidget({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: Text(group.leagueName, style: AppTypography.s14W400, overflow: TextOverflow.ellipsis)),
            const SizedBox(width: 8),
            Text(group.country, style: AppTypography.s12W400),
          ],
        ).paddingOnly(top: 16),
        ...group.matches.map((m) => MatchCardWidget(match: m)),
      ],
    );
  }
}
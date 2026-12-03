import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_score_container.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class MatchCardWidget extends StatelessWidget {
  final MatchItem match;

  const MatchCardWidget({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const .symmetric(vertical: 4),
      padding: const .all(12),
      decoration: BoxDecoration(color: AppColors.darkGrey, borderRadius: .circular(12)),
      child: Stack(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(match.homeTeam.name, textAlign: TextAlign.end, style: AppTypography.s14W400, overflow: TextOverflow.ellipsis),
              ),
              const SizedBox(width: 12),
              MatchScoreContainer(match: match),
              const SizedBox(width: 12),
              Expanded(
                child: Text(match.awayTeam.name, textAlign: TextAlign.start, style: AppTypography.s14W400, overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
          if (match.isLive)
            Align(alignment: Alignment.topRight,
              child: Container(width: 8, height: 8,
                decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
              ),
            ),
        ],
      ),
    );
  }
}
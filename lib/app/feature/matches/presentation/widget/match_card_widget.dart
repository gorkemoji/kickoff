import 'package:kickoff/app/feature/match_detail/presentation/view/match_detail_screen.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_score_container.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/common_live_circle.dart';
import 'package:material_ui/material_ui.dart';

class MatchCardWidget extends StatelessWidget {
  final MatchItem match;
  final String leagueName;
  final bool showDate;

  const MatchCardWidget({super.key, required this.match, this.leagueName = 'LEAGUE', this.showDate = false});

  @override
  Widget build(BuildContext context) {
    return InkWell(borderRadius: .circular(12),
      onTap: () => NavigatorUtil.push(context,
        MatchDetailScreen(match: match,
          leagueName: (leagueName.isNotEmpty && leagueName != 'LEAGUE')
              ? leagueName
              : (match.leagueName ?? 'LEAGUE'),
        ),
      ),
      child: Container(
        margin: const .symmetric(vertical: 4),
        padding: const .all(12),
        decoration: BoxDecoration(color: AppColors.darkGrey, borderRadius: .circular(12)),
        child: Stack(
          children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (match.weekTitle.isNotEmpty) ...[
                  Text(match.weekTitle, style: AppTypography.s12W400.copyWith(color: AppColors.accent)),
                  const SizedBox(height: 4),
                ],
                Row(
                  children: [
                    Expanded(
                      child: Text(match.homeTeam.name, textAlign: TextAlign.end, style: AppTypography.s14W400, overflow: TextOverflow.ellipsis),
                    ),
                    const SizedBox(width: 12),
                    MatchScoreContainer(match: match, showDate: showDate),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(match.awayTeam.name, textAlign: TextAlign.start, style: AppTypography.s14W400, overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
              ],
            ),
            if (match.isLive)
              Align(alignment: .topRight, child: CommonLiveCircle()),
          ],
        ),
      ),
    );
  }
}
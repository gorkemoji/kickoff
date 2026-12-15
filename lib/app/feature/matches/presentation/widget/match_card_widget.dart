import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/widget/common_live_circle.dart';
import 'package:kickoff/app/feature/match_detail/presentation/view/match_detail_view.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/presentation/util/color_parser_util.dart';
import 'package:kickoff/app/feature/matches/presentation/widget/match_score_container.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:material_ui/material_ui.dart';

class MatchCardWidget extends StatelessWidget {
  final MatchItem match;
  final String leagueName;
  final bool showDate;

  const MatchCardWidget({
    super.key,
    required this.match,
    this.leagueName = 'LEAGUE',
    this.showDate = false,
  });

  @override
  Widget build(BuildContext context) {
    final homeColor = ColorParserUtil.parseHexColor(match.homeTeam.firstColor);
    final awayColor = ColorParserUtil.parseHexColor(match.awayTeam.firstColor);

    return GestureDetector(
      onTap: () => NavigatorUtil.push(
        context,
        MatchDetailView(
          match: match,
          leagueName: (leagueName.isNotEmpty && leagueName != 'LEAGUE')
              ? leagueName
              : (match.leagueName ?? 'LEAGUE'),
        ),
      ),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: AppSpacing.xs.value),
        padding: EdgeInsets.all(AppSpacing.md.value),
        decoration: BoxDecoration(
          color: AppColors.darkGrey,
          borderRadius: AppBorderRadius.large.radius,
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (match.hasRoundInfo) ...[
                  Text(
                    context.locale.weekTitle(match.roundInfo!.trim()),
                    style: AppTypography.s12W400.copyWith(color: AppColors.accent),
                  ),
                  AppSpacing.xs.vertical,
                ],
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (homeColor != null) ...[
                            Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(color: homeColor, shape: BoxShape.circle),
                            ),
                            const SizedBox(width: 6),
                          ],
                          Flexible(
                            child: Text(
                              match.homeTeam.name,
                              textAlign: TextAlign.end,
                              style: AppTypography.s14W400,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AppSpacing.md.horizontal,
                    MatchScoreContainer(match: match, showDate: showDate),
                    AppSpacing.md.horizontal,
                    Expanded(
                      child: Row(
                        children: [
                          Flexible(
                            child: Text(
                              match.awayTeam.name,
                              textAlign: TextAlign.start,
                              style: AppTypography.s14W400,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (awayColor != null) ...[
                            const SizedBox(width: 6),
                            Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(color: awayColor, shape: BoxShape.circle),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (match.isLive)
              Align(alignment: Alignment.topRight, child: CommonLiveCircle()),
          ],
        ),
      ),
    );
  }
}

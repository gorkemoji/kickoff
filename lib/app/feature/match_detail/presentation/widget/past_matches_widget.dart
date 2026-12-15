import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/feature/match_detail/presentation/util/h2h_calculator_util.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/form_guide_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/probability_card.dart';
import 'package:kickoff/app/feature/matches/domain/entity/h2h_match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class PastMatchesWidget extends StatelessWidget {
  final MatchTeam homeTeam;
  final MatchTeam awayTeam;
  final List<H2hMatchItem> pastMatches;

  const PastMatchesWidget({
    super.key,
    required this.homeTeam,
    required this.awayTeam,
    required this.pastMatches,
  });

  @override
  Widget build(BuildContext context) {
    if (pastMatches.isEmpty) {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.darkGrey.withValues(alpha: 0.5),
          borderRadius: AppBorderRadius.medium.radius,
          border: Border.all(color: Colors.white10),
        ),
        child: Center(
          child: Text(
            context.locale.noPastMatchesHistory,
            style: AppTypography.s12W400.copyWith(color: Colors.white60),
          ),
        ),
      );
    }

    final homeAbbr = H2hCalculatorUtil.getAbbreviation(homeTeam.abbreviation, homeTeam.name);
    final awayAbbr = H2hCalculatorUtil.getAbbreviation(awayTeam.abbreviation, awayTeam.name);

    final summary = H2hCalculatorUtil.calculateSummary(
      homeName: homeTeam.name,
      awayName: awayTeam.name,
      pastMatches: pastMatches,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(context.locale.pastGames, style: AppTypography.fS36W600),
            Row(
              children: [
                FormGuideWidget(teamAbbr: homeAbbr, formList: summary.homeForm),
                const SizedBox(width: 12),
                FormGuideWidget(teamAbbr: awayAbbr, formList: summary.awayForm),
              ],
            ),
          ],
        ),
        AppSpacing.md.vertical,
        SizedBox(
          height: 56,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: ProbabilityCard(
                  percentageText: '${summary.homePercent}%',
                  labelText: homeAbbr,
                  percentage: summary.homePercent,
                  color: AppColors.accent,
                  textColor: Colors.black,
                  labelColor: Colors.black87,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ProbabilityCard(
                  percentageText: '${summary.drawPercent}%',
                  labelText: context.locale.draw,
                  percentage: summary.drawPercent,
                  color: AppColors.accent.withValues(alpha: 0.35),
                  textColor: Colors.white,
                  labelColor: Colors.white70,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ProbabilityCard(
                  percentageText: '${summary.awayPercent}%',
                  labelText: awayAbbr,
                  percentage: summary.awayPercent,
                  color: Colors.white,
                  textColor: Colors.black,
                  labelColor: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    ).paddingSymmetric(horizontal: 16);
  }
}

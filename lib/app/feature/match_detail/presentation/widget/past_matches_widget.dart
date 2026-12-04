import 'package:kickoff/app/feature/match_detail/presentation/util/h2h_calculator_util.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/form_guide_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/probability_card.dart';
import 'package:kickoff/app/feature/matches/domain/entity/h2h_match_item.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class PastMatchesWidget extends StatelessWidget {
  final String homeName;
  final String awayName;
  final String homeAbbr;
  final String awayAbbr;
  final List<H2hMatchItem> pastMatches;

  const PastMatchesWidget({super.key, required this.homeName,
    required this.awayName,
    required this.homeAbbr,
    required this.awayAbbr,
    required this.pastMatches,
  });

  @override
  Widget build(BuildContext context) {
    if (pastMatches.isEmpty) return const SizedBox.shrink();
    final summary = H2hCalculatorUtil.calculateSummary(homeName: homeName, awayName: awayName, pastMatches: pastMatches);

    return Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Past Games', style: AppTypography.fS36W600),
            Row(
              children: [
                FormGuideWidget(teamAbbr: homeAbbr, formList: summary.homeForm),
                const SizedBox(width: 12),
                FormGuideWidget(teamAbbr: awayAbbr, formList: summary.awayForm),
              ],
            ),
          ],
        ),
        SizedBox(height: 60,
          child: Row(crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: ProbabilityCard(percentageText: '${summary.homePercent}%', labelText: homeAbbr,
                  percentage: summary.homePercent, color: AppColors.accent,
                  textColor: Colors.black, labelColor: Colors.black54,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ProbabilityCard(percentageText: '${summary.awayPercent}%', labelText: awayAbbr,
                  percentage: summary.awayPercent, color: Colors.white,
                  textColor: Colors.black, labelColor: Colors.black54,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ProbabilityCard(percentageText: '${summary.drawPercent}%', labelText: 'DRAW',
                  percentage: summary.drawPercent, color: AppColors.accent.withValues(alpha: 0.45),
                  textColor: Colors.white, labelColor: Colors.white70,
                ),
              ),
            ],
          ),
        ),
      ],
    ).paddingSymmetric(horizontal: 16);
  }
}
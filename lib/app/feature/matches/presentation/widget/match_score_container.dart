import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/feature/matches/domain/helper/match_score_helper.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:kickoff/core/extension/date_extension.dart';
import 'package:material_ui/material_ui.dart';

class MatchScoreContainer extends StatelessWidget {
  final MatchItem match;
  final bool showDate;

  const MatchScoreContainer({
    super.key,
    required this.match,
    this.showDate = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color textColor = match.isLive ? AppColors.textSecondary : AppColors.textPrimary;
    final String? statusNote = MatchScoreHelper.formatStatusNote(match);

    if (match.status == MatchStatus.upcoming && showDate && match.startTime != null) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.accent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              match.startTime!.toFormattedShortDate().toUpperCase(),
              style: AppTypography.s10W400.copyWith(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.bold,
                fontSize: 10,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              match.startTime!.toFormattedTime(),
              style: AppTypography.s14W400.copyWith(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      );
    }

    final String scoreText = MatchScoreHelper.formatScoreText(match, showDate: false);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: match.isLive ? AppColors.accent : Colors.red,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(scoreText, style: AppTypography.s14W400.copyWith(color: textColor)),
          if (statusNote != null && statusNote.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(statusNote, style: AppTypography.s10W400.copyWith(color: textColor)),
          ],
        ],
      ),
    );
  }
}

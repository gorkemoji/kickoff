import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/helper/match_score_helper.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class MatchScoreContainer extends StatelessWidget {
  final MatchItem match;

  const MatchScoreContainer({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    final String scoreText = MatchScoreHelper.formatScoreText(match);
    final String? statusNote = MatchScoreHelper.formatStatusNote(match);

    return Container(
      padding: const .symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: match.isLive ? Colors.red : AppColors.accent,
        borderRadius: .circular(8),
      ),
      child: Column(
        children: [
          Text(scoreText,
            style: AppTypography.s14W400.copyWith(color: AppColors.textSecondary, fontWeight: FontWeight.bold),
          ),
          if (statusNote != null && statusNote.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(statusNote,
              style: AppTypography.s10W400.copyWith(color: AppColors.textSecondary, fontWeight: FontWeight.bold),
            ),
          ],
        ],
      ),
    );
  }
}